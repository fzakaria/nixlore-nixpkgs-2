From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 19.1.0 -> 20.0.0
Date: Sun, 13 Dec 2020 10:03:02 +0000
Message-ID: <105454.c743982184@nixpkgs.nixlore.dev>
In-Reply-To: <105454@nixpkgs.nixlore.dev>
References: <105454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105454#issuecomment-743982184
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good catch!

```
# nix-build -A pkgs.pkgsi686Linux.python3.pkgs.pyopenssl
...
===== 1 failed, 513 passed, 3 skipped, 8 deselected, 5 warnings in 12.41s ======
builder for '/nix/store/hnvlbssv2ysv5k4z5qgqhfadllqlbb3a-python3.8-pyOpenSSL-20.0.0.drv' failed with exit code 1
error: build of '/nix/store/hnvlbssv2ysv5k4z5qgqhfadllqlbb3a-python3.8-pyOpenSSL-20.0.0.drv' failed
```
