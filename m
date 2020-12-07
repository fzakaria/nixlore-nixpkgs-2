From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbs2: 0.1.6 -> 0.2.2
Date: Mon, 07 Dec 2020 10:37:14 +0000
Message-ID: <106133.c739832241@nixpkgs.nixlore.dev>
In-Reply-To: <106133@nixpkgs.nixlore.dev>
References: <106133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106133#issuecomment-739832241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106133` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- kbs2
```
test kbs2::backend::tests::test_ragelib_rewrap_keyfile ... FAILED

failures:

---- kbs2::backend::tests::test_ragelib_rewrap_keyfile stdout ----
thread 'kbs2::backend::tests::test_ragelib_rewrap_keyfile' panicked at 'called `Result::unwrap()` on an `Err` value: unable to decrypt (backend reports: ExcessiveWork { required: 19, target: 19 })', src/kbs2/backend.rs:300:86
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    kbs2::backend::tests::test_ragelib_rewrap_keyfile

test result: FAILED. 24 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out

error: test failed, to rerun pass '--bin kbs2'
```
