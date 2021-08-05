From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.3.1 -> 2.4.0
Date: Thu, 05 Aug 2021 19:10:18 +0000
Message-ID: <132723.c893715883@nixpkgs.nixlore.dev>
In-Reply-To: <132723@nixpkgs.nixlore.dev>
References: <132723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132723#issuecomment-893715883
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup will need to:

```
builder for '/nix/store/q4rlmbjab0wcg2pg0v4ff1sqz1ifha6a-timescaledb-2.4.0.drv' failed with exit code 1; last 10 log lines:
  -- Using compiler GNU
  -- Could NOT find Git (missing: GIT_EXECUTABLE) 
  -- Using pg_config /nix/store/62y7ic9swvqhfimsqc0xd6xsh0j20vim-postgresql-11.12/bin/pg_config
  -- Compiling against PostgreSQL version 11.12
  CMake Error at CMakeLists.txt:342 (message):
    TimescaleDB only supports PostgreSQL 12 and 13
  
  
  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
```
