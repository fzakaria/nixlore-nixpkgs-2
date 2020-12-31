From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.delta: 0.4.5 -> 0.5.0
Date: Thu, 31 Dec 2020 01:53:58 +0000
Message-ID: <108006.c752814831@nixpkgs.nixlore.dev>
In-Reply-To: <108006@nixpkgs.nixlore.dev>
References: <108006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108006#issuecomment-752814831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108006` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- bat-extras.batdiff
- gitAndTools.delta

delta:
```
failures:

---- main_tests::test_diff_empty_vs_non_empty_file stdout ----
thread 'main_tests::test_diff_empty_vs_non_empty_file' panicked at 'assertion failed: `(left == right)`
  left: `2`,
 right: `1`', src/main.rs:533:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- main_tests::test_diff_same_non_empty_file stdout ----
thread 'main_tests::test_diff_same_non_empty_file' panicked at 'assertion failed: `(left == right)`
  left: `2`,
 right: `0`', src/main.rs:539:13

---- main_tests::test_diff_two_non_empty_files stdout ----
thread 'main_tests::test_diff_two_non_empty_files' panicked at 'assertion failed: `(left == right)`
  left: `2`,
 right: `1`', src/main.rs:533:13


failures:
    main_tests::test_diff_empty_vs_non_empty_file
    main_tests::test_diff_same_non_empty_file
    main_tests::test_diff_two_non_empty_files

test result: FAILED. 208 passed; 3 failed; 6 ignored; 0 measured; 0 filtered out
```
