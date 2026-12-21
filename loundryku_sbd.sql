-- =====================================================================
-- TUGAS BESAR SISTEM BASIS DATA - STITEK BONTANG
-- Objek studi kasus : Aplikasi manajemen laundry LaundryKu
-- Pembuat           : [NAMA LENGKAP] ([NIM])
--
-- Catatan: data di bawah adalah data SIMULASI (fiktif) yang dibuat
-- mengikuti struktur database aplikasi LaundryKu.
--
-- Cara menjalankan lewat CMD (bukan phpMyAdmin):
--   mysql -u root -p
--   SOURCE C:/path/ke/file/DB_SBD_loundryku.sql;
-- Atau ketik/tempel per bagian agar bisa di-screenshot satu per satu.
-- =====================================================================


-- =====================================================================
-- BAGIAN 1 : DDL (Data Definition Language)
-- =====================================================================

DROP DATABASE IF EXISTS loundryku_sbd;
CREATE DATABASE loundryku_sbd CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE loundryku_sbd;

SHOW DATABASES;

-- Tabel 1: pelanggan
CREATE TABLE pelanggan (
    id          INT AUTO_INCREMENT,
    nama        VARCHAR(100) NOT NULL,
    no_hp       VARCHAR(25),
    email       VARCHAR(120),
    alamat      TEXT,
    dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_pelanggan PRIMARY KEY (id),
    CONSTRAINT uq_pelanggan_hp UNIQUE (no_hp)
) ENGINE=InnoDB;

-- Tabel 2: layanan
CREATE TABLE layanan (
    id            INT AUTO_INCREMENT,
    nama_layanan  VARCHAR(100)  NOT NULL,
    harga_per_kg  DECIMAL(12,2) NOT NULL,
    estimasi_hari INT DEFAULT 3,
    keterangan    VARCHAR(255),
    CONSTRAINT pk_layanan PRIMARY KEY (id),
    CONSTRAINT uq_layanan_nama UNIQUE (nama_layanan)
) ENGINE=InnoDB;

-- Tabel 3: transaksi (satu baris = satu nota cucian)
CREATE TABLE transaksi (
    id           INT AUTO_INCREMENT,
    pelanggan_id INT           NOT NULL,
    layanan_id   INT           NOT NULL,
    tanggal      DATETIME DEFAULT CURRENT_TIMESTAMP,
    berat_kg     DECIMAL(10,2) NOT NULL,
    harga_per_kg DECIMAL(12,2) NOT NULL,
    total_harga  DECIMAL(12,2) NOT NULL,
    status       ENUM('Menunggu','Diproses','Selesai','Diambil')
                 DEFAULT 'Menunggu',
    catatan      TEXT,
    CONSTRAINT pk_transaksi PRIMARY KEY (id),
    CONSTRAINT fk_transaksi_pelanggan FOREIGN KEY (pelanggan_id)
        REFERENCES pelanggan (id),
    CONSTRAINT fk_transaksi_layanan FOREIGN KEY (layanan_id)
        REFERENCES layanan (id)
) ENGINE=InnoDB;

SHOW TABLES;
DESC pelanggan;
DESC layanan;
DESC transaksi;


-- =====================================================================
-- BAGIAN 2 : DML (Data Manipulation Language)
-- Urutan INSERT: tabel induk dulu (pelanggan, layanan), baru transaksi.
-- =====================================================================

INSERT INTO pelanggan (nama, no_hp, email, alamat) VALUES
('Andi Saputra', '081200000001', 'andi.saputra@example.com', 'Jl. Tanjung Laut No. 12, Bontang'),
('Siti Rahma', '081200000002', 'siti.rahma@example.com', 'Jl. Rawa Indah No. 5, Bontang'),
('Budi Santoso', '081200000003', 'budi.santoso@example.com', 'Jl. Loktuan No. 8, Bontang'),
('Dewi Lestari', '081200000004', 'dewi.lestari@example.com', 'Jl. Api-Api No. 21, Bontang'),
('Rizky Pratama', '081200000005', 'rizky.pratama@example.com', 'Jl. Bontang Baru No. 3, Bontang'),
('Nur Aini', '081200000006', 'nur.aini@example.com', 'Jl. Guntung No. 14, Bontang'),
('Hendra Wijaya', '081200000007', 'hendra.wijaya@example.com', 'Jl. Berbas Pantai No. 9, Bontang'),
('Maya Sari', '081200000008', 'maya.sari@example.com', 'Jl. Belimbing No. 17, Bontang'),
('Fajar Nugroho', '081200000009', 'fajar.nugroho@example.com', 'Jl. Kanaan No. 2, Bontang'),
('Lina Marlina', '081200000010', 'lina.marlina@example.com', 'Jl. Gunung Telihan No. 6, Bontang');

INSERT INTO layanan (nama_layanan, harga_per_kg, estimasi_hari, keterangan) VALUES
('Reguler', 5000, 3, 'Cuci dan setrika reguler'),
('Cuci Lipat', 4500, 2, 'Cuci dan lipat rapi'),
('Cuci Saja', 4000, 2, 'Bersih dan harum'),
('Express', 10000, 1, 'Layanan cepat dan bersih'),
('Setrika Saja', 4000, 2, 'Setrika tanpa cuci'),
('Cuci Setrika Premium', 7000, 3, 'Pewangi premium'),
('Cuci Kering', 3500, 1, 'Cuci dan kering tanpa setrika'),
('Cuci Selimut', 9000, 4, 'Selimut dan sprei'),
('Cuci Jaket', 8000, 3, 'Jaket dan jas'),
('Express Setrika', 12000, 1, 'Cuci setrika kilat');

-- total_harga = berat_kg x harga_per_kg
INSERT INTO transaksi
    (pelanggan_id, layanan_id, tanggal, berat_kg, harga_per_kg, total_harga, status, catatan)
VALUES
(1, 1, '2026-12-01 09:15:00', 4.50, 5000.00, 22500.00, 'Diambil', ''),
(2, 2, '2026-12-02 10:30:00', 3.00, 4500.00, 13500.00, 'Diambil', ''),
(3, 4, '2026-12-03 08:45:00', 2.50, 10000.00, 25000.00, 'Diambil', 'Dibutuhkan besok pagi'),
(4, 6, '2026-12-05 14:00:00', 5.00, 7000.00, 35000.00, 'Diambil', ''),
(5, 3, '2026-12-07 16:20:00', 6.00, 4000.00, 24000.00, 'Selesai', ''),
(1, 6, '2026-12-09 11:10:00', 3.50, 7000.00, 24500.00, 'Selesai', 'Pisahkan pakaian putih'),
(6, 5, '2026-12-11 13:40:00', 2.00, 4000.00, 8000.00, 'Selesai', ''),
(7, 8, '2026-12-13 09:00:00', 4.00, 9000.00, 36000.00, 'Diproses', 'Selimut tebal'),
(8, 1, '2026-12-15 15:25:00', 5.50, 5000.00, 27500.00, 'Diproses', ''),
(9, 10, '2026-12-17 10:05:00', 3.00, 12000.00, 36000.00, 'Menunggu', 'Antar ke rumah'),
(2, 7, '2026-12-18 17:30:00', 7.00, 3500.00, 24500.00, 'Menunggu', ''),
(3, 9, '2026-12-19 08:10:00', 1.50, 8000.00, 12000.00, 'Menunggu', 'Jaket kulit sintetis');

-- Tampilkan seluruh isi tiap tabel
SELECT * FROM pelanggan;
SELECT * FROM layanan;
SELECT * FROM transaksi;


-- =====================================================================
-- BAGIAN 3 : DQL - Query Relasional (JOIN)
-- =====================================================================

-- JOIN 1 (INNER JOIN 3 tabel): detail transaksi lengkap
SELECT t.id          AS no_transaksi,
       t.tanggal,
       p.nama        AS pelanggan,
       l.nama_layanan,
       t.berat_kg,
       t.harga_per_kg,
       t.total_harga,
       t.status
FROM transaksi t
INNER JOIN pelanggan p ON p.id = t.pelanggan_id
INNER JOIN layanan l   ON l.id = t.layanan_id
ORDER BY t.id;

-- JOIN 2 (INNER JOIN + GROUP BY): pendapatan per layanan
-- (hanya transaksi berstatus Selesai atau Diambil)
SELECT l.nama_layanan,
       COUNT(t.id)        AS jumlah_transaksi,
       SUM(t.berat_kg)    AS total_kg,
       SUM(t.total_harga) AS pendapatan
FROM transaksi t
INNER JOIN layanan l ON l.id = t.layanan_id
WHERE t.status IN ('Selesai','Diambil')
GROUP BY l.id, l.nama_layanan
ORDER BY pendapatan DESC;

-- JOIN 3 (LEFT JOIN): pelanggan yang belum pernah bertransaksi
SELECT p.id, p.nama, p.no_hp
FROM pelanggan p
LEFT JOIN transaksi t ON t.pelanggan_id = p.id
WHERE t.id IS NULL;

-- JOIN 4 (INNER JOIN + GROUP BY + HAVING): pelanggan dengan lebih dari
-- satu transaksi beserta total belanjanya
SELECT p.nama,
       COUNT(t.id)        AS jumlah_transaksi,
       SUM(t.total_harga) AS total_belanja
FROM pelanggan p
INNER JOIN transaksi t ON t.pelanggan_id = p.id
GROUP BY p.id, p.nama
HAVING COUNT(t.id) > 1
ORDER BY total_belanja DESC;


-- =====================================================================
-- BAGIAN 4 : Simulasi UPDATE dan DELETE
-- =====================================================================

-- UPDATE: transaksi nomor 8 (selimut) selesai dikerjakan
SELECT id, status FROM transaksi WHERE id = 8;

UPDATE transaksi
SET status = 'Selesai'
WHERE id = 8;

SELECT id, status FROM transaksi WHERE id = 8;

-- DELETE yang DITOLAK karena Foreign Key (pelanggan 1 punya transaksi).
-- Perintah di bawah menghasilkan error 1451; tunjukkan di video:
-- DELETE FROM pelanggan WHERE id = 1;

-- DELETE yang BERHASIL (pelanggan 10 belum punya transaksi)
SELECT COUNT(*) AS sebelum FROM pelanggan;
DELETE FROM pelanggan WHERE id = 10;
SELECT COUNT(*) AS sesudah FROM pelanggan;


-- =====================================================================
-- BAGIAN 5 : Backup database (jalankan di CMD biasa, BUKAN di prompt mysql>)
--   mysqldump -u root -p loundryku_sbd > DB_SBD_[NIM]_[NAMA_MAHASISWA].sql
-- =====================================================================
