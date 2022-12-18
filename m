From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: unstable-2022-10-03 -> unstable-2023-01-30, more platforms
Date: Sun, 18 Dec 2022 23:09:44 +0000
Message-ID: <203943.c1356897904@nixpkgs.nixlore.dev>
In-Reply-To: <203943@nixpkgs.nixlore.dev>
References: <203943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203943#issuecomment-1356897904
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm still having no luck with the aarch64-darwin CI, this time for reasons that feel entirely outside of my control. Must not be my year haha.

```
deleting unused links...
note: currently hard linking saves 0.00 MiB
copying path '/nix/store/b6y2prxms56m2kzssqdkcgxxrf83yx4d-clang-11.1.0' from 'https://cache.nixos.org'...
trying https://github.com/open-watcom/open-watcom-v2/archive/de461d35171d88ea80030608597699cb89e1dbe6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/dkmq62ibx58cmci1nq1rbwsc0y067r85-cctools-binutils-darwin-973.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kvqy6garv73hnn6iiaparwicvskacflp-cctools-binutils-darwin-wrapper-973.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fb4rdxr69sy1vsi98z3njxjzdq3rj3ah-clang-wrapper-11.1.0' from 'https://cache.nixos.org'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
copying path '/nix/store/mnr2a6hn5ng7a0rdnklwlk3k8ifpvvi5-stdenv-darwin' from 'https://cache.nixos.org'...
running auto-GC to free 52286640128 bytes
finding garbage collector roots...
deleting garbage...
deleting unused links...
note: currently hard linking saves 0.00 MiB
100 69.9M    0 69.9M    0     0  6974k      0 --:--:--  0:00:10 --:--:-- 9375k
unpacking source archive /private/tmp/nix-build-source.drv-0/de461d35171d88ea80030608597699cb89e1dbe6.tar.gz
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/bld/clib/startup/a/seg16.asm': No space left on device
running auto-GC to free 53642264576 bytes
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/bld/clib/startup/a/seg386.asm': No space left on device
error (ignored): error: cannot bind to socket '/nix/var/nix/gc-socket/socket': No space left on device
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/bld/clib/startup/a/seh386v2.asm': No space left on device
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/bld/clib/startup/a/stjmp086.asm': No space left on device
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/bld/clib/startup/a/stjmp386.asm': No space left on device
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/bld/clib/startup/a/stjmpaxp.asm': No space left on device
[...]
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/zipup.sh': No space left on device
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/zipuprel.cmd': No space left on device
mv: cannot create regular file '/nix/store/mkmlzcqh93w8f1hbrvm231ixpk397ahx-source/zipuprel.sh': No space left on device
error: writing to file: No space left on device
```
