From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.delta: 0.4.4 -> 0.4.5
Date: Wed, 23 Dec 2020 12:24:09 +0000
Message-ID: <107460.c750254862@nixpkgs.nixlore.dev>
In-Reply-To: <107460@nixpkgs.nixlore.dev>
References: <107460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107460#issuecomment-750254862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107460` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- bat-extras.batdiff
- gitAndTools.delta

gitAndTools.delta
```
failures:

---- main_tests::test_diff_differing_files stdout ----
thread 'main_tests::test_diff_differing_files' panicked at 'assertion failed: `(left == right)`
  left: `2`,
 right: `1`', src/main.rs:534:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- main_tests::test_diff_same_non_empty_file stdout ----
thread 'main_tests::test_diff_same_non_empty_file' panicked at 'assertion failed: `(left == right)`
  left: `2`,
 right: `0`', src/main.rs:516:9


failures:
    main_tests::test_diff_differing_files
    main_tests::test_diff_same_non_empty_file

test result: FAILED. 204 passed; 2 failed; 6 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--bin delta'
```
