From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion: fix build on darwin
Date: Mon, 30 Nov 2020 11:57:20 +0000
Message-ID: <105395.c735741939@nixpkgs.nixlore.dev>
In-Reply-To: <105395@nixpkgs.nixlore.dev>
References: <105395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105395#issuecomment-735741939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:

```
test result: ok. 202 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/x86_64-apple-darwin/release/deps/ion-dded52572a699b0b

running 1 test
test binary::completer::tests::filename_completion ... FAILED

failures:

---- binary::completer::tests::filename_completion stdout ----
thread 'binary::completer::tests::filename_completion' panicked at 'assertion failed: `(left == right)`
  left: `[]`,
 right: `["~/"]`', src/binary/completer.rs:345:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    binary::completer::tests::filename_completion

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--bin ion'
```
