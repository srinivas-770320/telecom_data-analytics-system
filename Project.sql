show databases;
use verzion_telecom_analytics;
show tables;
create table employe(empid int,name varchar(25),department varchar(20));
desc employee;
select * from employe;
insert into employe(empid,name,department)values(101,'sai','Network Engineering'),(102,'shashank','servicenow');
select * from employe;
ALTER TABLE employe RENAME TO Employees;
CREATE TABLE Usage_Logs (
    usage_id INT PRIMARY KEY,
    empid INT, 
    data_gb DECIMAL(5,2), -- Tracks data like 5.50 GB
    usage_date DATE,
    FOREIGN KEY (empid) REFERENCES Employees(empid)
);
SELECT Employees.name, Usage_Logs.usage_date 
FROM Employees 
INNER JOIN Usage_Logs ON Employees.empid = Usage_Logs.empid;
-- Adding two records for 'sai' (empid 101)
INSERT INTO Usage_Logs (usage_id, empid, data_gb, usage_date) 
VALUES (1, 101, 5.50, '2026-02-10');

INSERT INTO Usage_Logs (usage_id, empid, data_gb, usage_date) 
VALUES (2, 101, 2.75, '2026-02-11');
SELECT 
    Employees.name, 
    SUM(Usage_Logs.data_gb) AS Total_Usage
FROM Employees
INNER JOIN Usage_Logs ON Employees.empid = Usage_Logs.empid
GROUP BY Employees.name;
SELECT 
    Employees.name, 
    SUM(Usage_Logs.data_gb) AS Total_Usage
FROM Employees
INNER JOIN Usage_Logs ON Employees.empid = Usage_Logs.empid
GROUP BY Employees.name
-- The final simple filter:
HAVING Total_Usage > 5.00;