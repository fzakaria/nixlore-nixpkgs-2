From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Fri, 04 Nov 2022 11:17:54 +0000
Message-ID: <198805.c1303284460@nixpkgs.nixlore.dev>
In-Reply-To: <198805@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#issuecomment-1303284460
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim I don't see where `sqlite` is a direct dependency:

```
…/arrow (89f9a09 🏷  go/v10.0.0) via 🐹 via 🐍
❯ rg sqlite -t cpp -l
cpp/src/arrow/flight/sql/server_test.cc
cpp/src/arrow/flight/sql/test_server_cli.cc
cpp/src/arrow/flight/sql/example/sqlite_server.cc
cpp/src/arrow/flight/sql/example/sqlite_statement_batch_reader.h
cpp/src/arrow/flight/sql/example/sqlite_type_info.cc
cpp/src/arrow/flight/sql/example/sqlite_server.h
cpp/src/arrow/flight/sql/example/sqlite_tables_schema_batch_reader.h
cpp/src/arrow/flight/sql/example/sqlite_sql_info.cc
cpp/src/arrow/flight/sql/example/sqlite_statement_batch_reader.cc
cpp/src/arrow/flight/sql/example/sqlite_statement.h
cpp/src/arrow/flight/sql/example/sqlite_tables_schema_batch_reader.cc
cpp/src/arrow/flight/sql/example/sqlite_statement.cc
```

It appears only to be in tests and examples.
