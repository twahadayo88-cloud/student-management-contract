// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {

    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private studentExists;

    // Function runs before to check that student exisit or not......
    modifier onlyExisting(uint _id) {
        require(studentExists[_id], "Student does not exist");
        _;
    }

    // Add new student 
    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!studentExists[_id], "Student already exists");
        students[_id] = Student(_id, _name, _age, _department);
        studentExists[_id] = true;
    }

    // updating exisiting student data
    function updateStudent(uint _id, string memory _name, uint _age, string memory _department)
        public
        onlyExisting(_id)
    {
        students[_id] = Student(_id, _name, _age, _department);
    }

    // fetch the student data
    function getStudent(uint _id)
        public
        view
        onlyExisting(_id)
        returns (uint id, string memory name, uint age, string memory department)
    {
        Student memory s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}