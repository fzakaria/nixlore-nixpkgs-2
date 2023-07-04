From: "sirkonst" <sirkonst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_edgedb_2.3.1_=E2=86=92_3.0?=
Date: Tue, 04 Jul 2023 12:33:25 +0000
Message-ID: <241327.c1620167030@nixpkgs.nixlore.dev>
In-Reply-To: <241327@nixpkgs.nixlore.dev>
References: <241327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241327#issuecomment-1620167030
X-GitHub-Login: sirkonst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to update with:

![image](https://github.com/NixOS/nixpkgs/assets/69752/1242069e-5a5c-4222-bb15-95afa7731fe4)

but fail an error:

```
error: failed to run custom build command for `edgedb-cli v3.3.0 (/build/source)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/edgedb-cli-ef69b166ca09f3e5/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=/build/source/tests/shared-client-testcases/connection_testcases.json

  --- stderr
  thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', build.rs:90:73
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

I don't have an idea yet to solve it...
