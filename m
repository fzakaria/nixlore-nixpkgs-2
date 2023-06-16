From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Fri, 16 Jun 2023 17:48:48 +0000
Message-ID: <237856.c1595037246@nixpkgs.nixlore.dev>
In-Reply-To: <237856@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856#issuecomment-1595037246
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having said that `wineWowPackages.waylandFull.stdenv.cc.cc` (a dependency of `wineWowPackages.waylandFull`) somehoow fails to build for me now. Has something to do with library search path (might also be my local patches):

```
/nix/store/163svia93c95033jqv72yin4vwm4s8v8-binutils-patchelfed-ld-2.40/bin/ld: skipping incompatible /nix/store/8gf90snmvzp1sg5h68lrn1qiw5vchnfg-glibc-2.37-8/lib/libc.so when searching for -lc
```
