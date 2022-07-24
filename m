From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Sun, 24 Jul 2022 23:07:18 +0000
Message-ID: <170215.c1193412054@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1193412054
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc it looks like @OfBorg's disk is OfFull:

```
building '/nix/store/vm35m3pmsb15n0p0hi9qf33n3aam77b3-glibc-2.35-163.drv'...
unpacking sources
unpacking source archive /nix/store/hsji8dkz2azgn3ylyzx9898qyrf46axv-glibc-2.35.tar.xz
error: creating file '/nix/store/v4nsp8wi4p9iv73202k9kp0hbcj1lfcr-source/libcxx/test/std/re/re.alg/re.alg.search/basic.pass.cpp': No space left on device
error: some substitutes for the outputs of derivation '/nix/store/xd2kwgl7svnddcmxr1kglcyxcmac8qzf-source.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
tar: glibc-2.35/iconvdata/jis0208.h: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/jis0212.c: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/jis0212.h: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/jisx0213.c: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/jisx0213.h: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/johab.c: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/koi-8.c: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/koi8-r.c: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/koi8-ru.c: Cannot open: No space left on device
tar: glibc-2.35/iconvdata/koi8-t.c: Cannot open: No space left on device
...
```
