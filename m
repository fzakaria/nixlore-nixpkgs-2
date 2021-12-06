From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] perlPackages.DBDSQLite: 1.66 -> 1.70, fix build
Date: Mon, 06 Dec 2021 07:01:29 +0000
Message-ID: <148902.c986492230@nixpkgs.nixlore.dev>
In-Reply-To: <148902@nixpkgs.nixlore.dev>
References: <148902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148902#issuecomment-986492230
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for those that are curious, test output:

```
t/51_table_column_metadata.t .......................... 1/?
#   Failed test 'data type is correct'
#   at t/51_table_column_metadata.t line 22.
#          got: 'INTEGER'
#     expected: 'integer'

#   Failed test 'data type is correct'
#   at t/51_table_column_metadata.t line 22.
#          got: 'INTEGER'
#     expected: 'integer'
# Looks like you failed 2 tests of 32.
```
