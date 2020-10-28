From: "faizanakram99" <faizanakram99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insufficient documentation about usage of services like mysql
Date: Wed, 28 Oct 2020 11:41:09 +0000
Message-ID: <101921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101921
X-GitHub-Login: faizanakram99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Insufficient documentation about usage of services like mysql

I'm struggling to even get mysql up and running in it

i installed nix (default single-user mode), installed mysql package `nix-env -i mysql-server`

now when i try to start mysql service, `mysqld` it throws some error

```
mysqld: File './binlog.index' not found (OS errno 13 - Permission denied)
2020-10-28T11:15:21.172453Z 0 [System] [MY-010116] [Server] /nix/store/zjbxrbgq16m6by8prrpd4kvglfkw8f1n-mysql-8.0.17/bin/mysqld (mysqld 8.0.17) starting as process 46082
2020-10-28T11:15:21.174831Z 0 [Warning] [MY-010091] [Server] Can't create test file /var/lib/mysql/mysqld_tmp_file_case_insensitive_test.lower-test
2020-10-28T11:15:21.174839Z 0 [Warning] [MY-010159] [Server] Setting lower_case_table_names=2 because file system for /var/lib/mysql/ is case insensitive
2020-10-28T11:15:21.175002Z 0 [ERROR] [MY-010119] [Server] Aborting
2020-10-28T11:15:21.175135Z 0 [System] [MY-010910] [Server] /nix/store/zjbxrbgq16m6by8prrpd4kvglfkw8f1n-mysql-8.0.17/bin/mysqld: Shutdown complete (mysqld 8.0.17)  Source distribution.
```

The docs only contain a simple package installations `hello` which is simple binary and just works unlike `mysql` which is a service.

Upon googling I found something `configuraiton.nix` file. But docs only mention it once without saying anything about its path and what is it.

Sorry if this is not the proper repository to open an issue for docs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101921
