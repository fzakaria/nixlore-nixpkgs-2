From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbs2: 0.1.6 -> 0.2.1
Date: Wed, 09 Dec 2020 02:58:47 +0000
Message-ID: <106406.c741493969@nixpkgs.nixlore.dev>
In-Reply-To: <106406@nixpkgs.nixlore.dev>
References: <106406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106406#issuecomment-741493969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106406` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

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
