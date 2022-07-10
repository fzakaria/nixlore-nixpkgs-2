From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 13:28:59 +0000
Message-ID: <180931.c1179729351@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#issuecomment-1179729351
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m getting random “requires non-existent output 'out' errors when trying to do a built from a clean store. I’m guessing this is https://github.com/NixOS/nix/issues/6572, so I’ll just keep restarting the build until it succeeds.

```
error: derivation '/nix/store/1wpvs98liglkp339j5qk6svwh12fbh3a-python3-3.10.5.drv' requires non-existent output 'out' from input derivation '/nix/store/5ayjj7hzks53z7vbbw58sg6524ysglr2-openssl-1.1.1p.drv'
```
