USE sql_session_10;


CREATE TABLE Patients (
    Patient_ID CHAR(5) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID CHAR(5),
    Heart_Rate INT CHECK (Heart_Rate > 0),
    Blood_Pressure VARCHAR(15),
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

-- Thêm 50 bệnh nhân
INSERT INTO Patients (Patient_ID, Full_Name, Admission_Time) VALUES
('BN001', 'Nguyen Van A', '2026-05-01 08:00:00'),
('BN002', 'Tran Thi B', '2026-05-01 08:15:00'),
('BN003', 'Le Van C', '2026-05-01 08:30:00'),
('BN004', 'Pham Thi D', '2026-05-01 09:00:00'),
('BN005', 'Hoang Van E', '2026-05-01 09:10:00'),
('BN006', 'Vu Thi F', '2026-05-01 09:20:00'),
('BN007', 'Dang Van G', '2026-05-01 09:30:00'),
('BN008', 'Bui Thi H', '2026-05-01 10:00:00'),
('BN009', 'Do Van I', '2026-05-01 10:15:00'),
('BN010', 'Ho Thi K', '2026-05-01 10:30:00'),
('BN011', 'Ngo Van L', '2026-05-01 11:00:00'),
('BN012', 'Duong Thi M', '2026-05-01 11:10:00'),
('BN013', 'Ly Van N', '2026-05-01 11:20:00'),
('BN014', 'Dao Thi P', '2026-05-01 11:45:00'),
('BN015', 'Doan Van Q', '2026-05-01 12:00:00'),
('BN016', 'Chau Thi R', '2026-05-01 12:15:00'),
('BN017', 'Truong Van S', '2026-05-01 12:30:00'),
('BN018', 'Trinh Thi T', '2026-05-01 13:00:00'),
('BN019', 'Phan Van U', '2026-05-01 13:10:00'),
('BN020', 'Dinh Thi V', '2026-05-01 13:20:00'),
('BN021', 'Ha Van X', '2026-05-01 13:30:00'),
('BN022', 'Lam Thi Y', '2026-05-01 14:00:00'),
('BN023', 'Thai Van Z', '2026-05-01 14:15:00'),
('BN024', 'Mai Thi A', '2026-05-01 14:30:00'),
('BN025', 'Quach Van B', '2026-05-01 14:45:00'),
('BN026', 'Chu Thi C', '2026-05-01 15:00:00'),
('BN027', 'Phieu Van D', '2026-05-01 15:10:00'),
('BN028', 'Ton Thi E', '2026-05-01 15:20:00'),
('BN029', 'Ta Van F', '2026-05-01 15:30:00'),
('BN030', 'Phung Thi G', '2026-05-01 15:45:00'),
('BN031', 'Kieu Van H', '2026-05-01 16:00:00'),
('BN032', 'Mac Thi I', '2026-05-01 16:15:00'),
('BN033', 'Khong Van K', '2026-05-01 16:30:00'),
('BN034', 'Uong Thi L', '2026-05-01 16:45:00'),
('BN035', 'Luu Van M', '2026-05-01 17:00:00'),
('BN036', 'Diep Thi N', '2026-05-01 17:15:00'),
('BN037', 'Nhan Van P', '2026-05-01 17:30:00'),
('BN038', 'Vong Thi Q', '2026-05-01 17:45:00'),
('BN039', 'La Van R', '2026-05-01 18:00:00'),
('BN040', 'Thach Thi S', '2026-05-01 18:15:00'),
('BN041', 'Phi Van T', '2026-05-01 18:30:00'),
('BN042', 'Giang Thi U', '2026-05-01 18:45:00'),
('BN043', 'Vi Van V', '2026-05-01 19:00:00'),
('BN044', 'Cung Thi X', '2026-05-01 19:15:00'),
('BN045', 'Tieu Van Y', '2026-05-01 19:30:00'),
('BN046', 'Vuong Thi Z', '2026-05-01 19:45:00'),
('BN047', 'Nong Van A', '2026-05-01 20:00:00'),
-- 3 bệnh nhân mới nhập viện, CHƯA đo sinh hiệu
('BN048', 'Bang Thi B', '2026-05-05 14:00:00'),
('BN049', 'Kham Van C', '2026-05-05 14:15:00'),
('BN050', 'Chuc Thi D', '2026-05-05 14:30:00');

-- Thêm 50 bản ghi sinh hiệu (Vitals_Logs)
INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES
-- BN001 có 3 lần đo để test tìm bản ghi mới nhất
('BN001', 85, '120/80', '2026-05-01 08:10:00'),
('BN001', 125, '140/90', '2026-05-01 10:00:00'), -- Nhịp tim vượt 120 (CRITICAL lúc 10:00)
('BN001', 95, '125/82', '2026-05-01 12:00:00'), -- Lần đo mới nhất (STABLE)
-- BN002 có 2 lần đo
('BN002', 45, '90/60', '2026-05-01 08:30:00'), -- Dưới 50
('BN002', 48, '95/62', '2026-05-01 09:30:00'), -- Lần đo mới nhất vẫn dưới 50 (CRITICAL)
-- Các bệnh nhân khác (mỗi người 1 bản ghi cho đủ 50 rows)
('BN003', 75, '110/70', '2026-05-01 08:45:00'),
('BN004', 130, '150/95', '2026-05-01 09:15:00'), -- CRITICAL
('BN005', 80, '120/80', '2026-05-01 09:20:00'),
('BN006', 78, '115/75', '2026-05-01 09:40:00'),
('BN007', 82, '122/81', '2026-05-01 10:00:00'),
('BN008', 88, '128/84', '2026-05-01 10:15:00'),
('BN009', 42, '85/55', '2026-05-01 10:30:00'), -- CRITICAL
('BN010', 90, '130/85', '2026-05-01 10:45:00'),
('BN011', 76, '118/78', '2026-05-01 11:15:00'),
('BN012', 122, '145/92', '2026-05-01 11:30:00'), -- CRITICAL
('BN013', 81, '121/80', '2026-05-01 11:45:00'),
('BN014', 79, '119/79', '2026-05-01 12:00:00'),
('BN015', 84, '124/82', '2026-05-01 12:15:00'),
('BN016', 77, '117/77', '2026-05-01 12:30:00'),
('BN017', 83, '123/81', '2026-05-01 12:45:00'),
('BN018', 135, '160/100', '2026-05-01 13:15:00'), -- CRITICAL
('BN019', 86, '126/83', '2026-05-01 13:30:00'),
('BN020', 74, '114/74', '2026-05-01 13:45:00'),
('BN021', 89, '129/85', '2026-05-01 14:00:00'),
('BN022', 49, '98/64', '2026-05-01 14:15:00'), -- CRITICAL
('BN023', 85, '125/82', '2026-05-01 14:30:00'),
('BN024', 73, '113/73', '2026-05-01 14:45:00'),
('BN025', 91, '131/86', '2026-05-01 15:00:00'),
('BN026', 80, '120/80', '2026-05-01 15:15:00'),
('BN027', 72, '112/72', '2026-05-01 15:30:00'),
('BN028', 128, '148/94', '2026-05-01 15:45:00'), -- CRITICAL
('BN029', 87, '127/83', '2026-05-01 16:00:00'),
('BN030', 92, '132/87', '2026-05-01 16:15:00'),
('BN031', 82, '122/81', '2026-05-01 16:30:00'),
('BN032', 71, '111/71', '2026-05-01 16:45:00'),
('BN033', 140, '165/105', '2026-05-01 17:00:00'), -- CRITICAL
('BN034', 88, '128/84', '2026-05-01 17:15:00'),
('BN035', 70, '110/70', '2026-05-01 17:30:00'),
('BN036', 44, '88/58', '2026-05-01 17:45:00'), -- CRITICAL
('BN037', 93, '133/88', '2026-05-01 18:00:00'),
('BN038', 84, '124/82', '2026-05-01 18:15:00'),
('BN039', 69, '109/69', '2026-05-01 18:30:00'),
('BN040', 121, '141/91', '2026-05-01 18:45:00'), -- CRITICAL
('BN041', 86, '126/83', '2026-05-01 19:00:00'),
('BN042', 94, '134/89', '2026-05-01 19:15:00'),
('BN043', 83, '123/81', '2026-05-01 19:30:00'),
('BN044', 68, '108/68', '2026-05-01 19:45:00'),
('BN045', 125, '145/92', '2026-05-01 20:00:00'), -- CRITICAL
('BN046', 87, '127/83', '2026-05-01 20:15:00'),
('BN047', 95, '135/90', '2026-05-01 20:30:00');


-- Thao tác 2: Tối ưu hóa truy vấn 
CREATE INDEX idx_patient_id_record_time 
ON vitals_logs(Patient_ID,Record_Time);

-- Thao tác 3: Xây dựng Dashboard hiển thị 




CREATE VIEW ER_Dashboard_View 
AS SELECT 
	Log_ID,
	v.Patient_ID,
	CASE 
		WHEN Heart_Rate IS NULL THEN 'PENDING'
		ELSE Heart_Rate
	END AS Heart_Rate,
	Blood_Pressure,
	Record_Time,
	Full_Name,
	Admission_Time,
    CASE 
		WHEN Heart_Rate > 120 OR Heart_Rate < 50 THEN 'CRITICAL'
        ELSE 'STABLE'
	END AS Urgency_Level
FROM vitals_logs v
JOIN patients p
ON v.Patient_ID = p.Patient_ID;

SELECT * FROM ER_Dashboard_View;

-- Thao tác 4: Kiểm tra tính bảo mật 
UPDATE ER_Dashboard_View
SET Heart_Rate = 160
WHERE Patient_ID = 'BN001'
-- ==> không thể cập nhật
