-- CREATE COMMAND FOR THE DEPARTMENTS TABLE AND INSERT THE DATA INTO THE TABLE


CREATE TABLE IF NOT EXISTS departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments VALUES
(101, 'HR', 'Lucknow'),
(102, 'IT', 'Noida'),
(103, 'Finance', 'Delhi'),
(104, 'Marketing', 'Pune'),
(105, 'Sales', 'Mumbai'),
(106, 'Operations', 'Jaipur'),
(107, 'Support', 'Kanpur'),
(108, 'Development', 'Bangalore'),
(109, 'Testing', 'Hyderabad'),
(110, 'Research', 'Chennai'),
(111, 'Design', 'Kolkata'),
(112, 'Networking', 'Noida'),
(113, 'Security', 'Delhi'),
(114, 'Training', 'Lucknow'),
(115, 'Admin', 'Mumbai'),
(116, 'Logistics', 'Pune'),
(117, 'Quality', 'Jaipur'),
(118, 'Analytics', 'Bangalore'),
(119, 'Legal', 'Chennai'),
(120, 'Procurement', 'Hyderabad');


SELECT * FROM Departments;


-- CREATE COMMANDS FOR THE EMPLOYEES TABLE & INSERT DATA INTO THE TABLE
CREATE TABLE  IF NOT EXISTS employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT
);

INSERT INTO employees VALUES
(1, 'Rahul', 45000, 101),
(2, 'Priya', 55000, 102),
(3, 'Amit', 60000, 102),
(4, 'Neha', 40000, 103),
(5, 'Rohit', 35000, NULL),
(6, 'Sneha', 50000, 106),
(7, 'Karan', 65000, 101),
(8, 'Anjali', 70000, 108),
(9, 'Vikas', 42000, 104),
(10, 'Pooja', 48000, 105),
(11, 'Arjun', 75000, 109),
(12, 'Meena', 38000, 107),
(13, 'Suresh', 52000, 110),
(14, 'Kavita', 62000, 103),
(15, 'Deepak', 58000, 115),
(16, 'Nisha', 47000, 999),
(17, 'Varun', 80000, 118),
(18, 'Riya', 39000, 112),
(19, 'Manish', 67000, 108),
(20, 'Simran', 43000, NULL);


-- VERIFY DATA IS INSERTED INTO THE TABLE OR NOT
SELECT * FROM Employees;


-- JOIN  == INNER JOIN -- ONLY COMMON PARTS
SELECT Emp.emp_id, Emp.emp_name, Emp.salary, Dept.dept_name, Dept.location
FROM 
	Employees AS Emp
	INNER JOIN
	Departments AS Dept
	ON Emp.dept_id = Dept.dept_id;




-- ONLY LEFT + INNER JOIN :: LEFT CENTRIC RAHHENA HO
SELECT Emp.emp_id, Emp.emp_name, Emp.salary, Dept.dept_name, Dept.location
FROM 
	Departments AS Dept
	LEFt JOIN
	Employees AS Emp
	ON Emp.dept_id = Dept.dept_id;


	
SELECT Emp.emp_id, Emp.emp_name, Emp.salary, Dept.dept_name, Dept.location
FROM
	Employees AS Emp
	LEFT JOIN
	Departments AS Dept
	ON Emp.dept_id = Dept.dept_id;

	
-- ONLY RIGHT + INNER JION :: RIGHT FOCUS 
SELECT Emp.emp_id, Emp.emp_name, Emp.salary, Dept.dept_name, Dept.location
FROM
	Departments AS Dept
	RIGHT JOIN
	Employees AS Emp
	ON Emp.dept_id = Dept.dept_id;


-- FULL JOIN FOCUS
SELECT Emp.emp_id, Emp.emp_name, Emp.salary, Dept.dept_name, Dept.location
FROM
	Departments AS Dept
	FULL JOIN
	Employees AS Emp
	ON Emp.dept_id = Dept.dept_id;

--CORSS JOIN FOCUS	
SELECT Emp.emp_id, Emp.emp_name, Emp.salary, Dept.dept_name, Dept.location
FROM
	Departments AS Dept
	CROSS JOIN
	Employees AS Emp;
	
-- TO VRIFY THE THE DEPART IN WHICH NO EMPLOYEE IS ASSIGNED
SELECT * 
FROM Employees
WHERE  dept_id NOT IN (120,119,113,117,114,116,111);
 


























-- 1. Display employee name and department name
	SELECT emp.emp_name, dept.dept_name
	FROM
		Employees AS emp
		JOIN
		Departments AS dept
		ON emp.dept_id = dept.dept_id;

-- 2. Display all employees with department names

-- 3. Display all departments with employee names

-- 4. Find employees without a matching department
	SELECT *
	FROM
		Employees AS emp
		LEFT JOIN
		Departments AS dept
		ON emp.dept_id = dept.dept_id
	WHERE dept.dept_id IS NULL;





-- 1. Find departments without employees
-- 2. Find employees working in Lucknow
-- 3. Find employees earning more than 50000
-- 4. Display employees with their department locations
-- 5. Find employees working in the IT or HR department



































