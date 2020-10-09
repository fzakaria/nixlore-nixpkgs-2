From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.45.2 -> 0.46.0
Date: Fri, 09 Oct 2020 07:47:32 +0000
Message-ID: <100043.c706027956@nixpkgs.nixlore.dev>
In-Reply-To: <100043@nixpkgs.nixlore.dev>
References: <100043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100043#issuecomment-706027956
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with the following test failures for me:

```
starship> failures:
starship> ---- modules::golang::tests::folder_with_glide_yaml stdout ----
starship> thread 'modules::golang::tests::folder_with_glide_yaml' panicked at 'assertion failed: `(left == right)`
starship>   left: `Some("via \u{1b}[1;36m🐹 v1.12.1\u{1b}[0m ")`,
starship>  right: `None`', src/modules/golang.rs:162:9
starship> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
starship> failures:
starship>     modules::golang::tests::folder_with_glide_yaml
starship> test result: FAILED. 449 passed; 1 failed; 25 ignored; 0 measured; 10 filtered out
starship> error: test failed, to rerun pass '--lib'
starship> builder for '/nix/store/rqx5mhvr897i1n13rvkx9q29nd8xpk3f-starship-0.46.0.drv' failed with exit code 101

```
