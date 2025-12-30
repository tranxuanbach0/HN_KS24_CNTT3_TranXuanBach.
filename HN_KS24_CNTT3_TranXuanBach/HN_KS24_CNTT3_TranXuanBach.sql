CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    grade FLOAT DEFAULT 0,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Tran Xuan Bach', 'bach@gmail.com', '0901111111'),
(2, 'thieu tien dung', 'dung@gmail.com', '0902222222'),
(3, 'hoang xuan vinh', 'vinh@gmail.com', '0903333333'),
(4, 'dinh trong an', 'an@gmail.com', '0904444444'),
(5, 'nguyen phu trieu', 'trieu@gmail.com', '0905555555');

INSERT INTO Course VALUES
(101, 'Co so du lieu', 3),
(102, 'Lap trinh C', 4),
(103, 'Lap trinh Web', 3),
(104, 'Mang may tinh', 3),
(105, 'He dieu hanh', 4);

INSERT INTO Enrollment VALUES
(1, 101, 8),
(2, 103, 7),
(3, 102, 6),
(4, 104, 9),
(5, 105, 8);

UPDATE Enrollment
SET grade = 9.0
WHERE student_id = 2 AND course_id = 3;

SELECT full_name, email, phone
FROM Student;

DELETE FROM Course
WHERE course_id = 101;

-- Nếu không xóa được thì là do:
-- Khóa học này đang được sinh viên đăng ký trong bảng Enrollment
-- Nên hệ thống không cho xóa để tránh mất dữ liệu liên quan

