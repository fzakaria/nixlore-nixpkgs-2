From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ast-grep: 11.1 -> 12.2
Date: Fri, 29 Sep 2023 16:49:15 +0000
Message-ID: <257385.c1741202783@nixpkgs.nixlore.dev>
In-Reply-To: <257385@nixpkgs.nixlore.dev>
References: <257385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257385#issuecomment-1741202783
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get the error on the new version:
```
ast-grep> test verify::test_case::tests::test_verify_snapshot_with_existing ... ok
ast-grep> test verify::test_case::tests::test_verify_snapshot_without_existing_2 ... ok
ast-grep> test print::interactive_print::test::test_open_editor ... ok
ast-grep> test test_cli::test_run ... ok
ast-grep> ./src/verify/mod.rs:88:      Some(result)
ast-grep> test run::test::test_run_with_specific_lang ... ok
ast-grep> test scan::test::test_run_with_config ... ok
ast-grep> test run::test::test_run_with_pattern ... ok
ast-grep> failures:
ast-grep> ---- verify::test_case::tests::test_unmatching_id stdout ----
ast-grep> note: test did not panic as expected
ast-grep> failures:
ast-grep>     verify::test_case::tests::test_unmatching_id
ast-grep> test result: FAILED. 64 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.04s
ast-grep> error: test failed, to rerun pass `-p ast-grep --lib`
```
