From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: 2021-11-01 -> 2022-02-01
Date: Thu, 10 Mar 2022 10:50:56 +0000
Message-ID: <160054.c1063919855@nixpkgs.nixlore.dev>
In-Reply-To: <160054@nixpkgs.nixlore.dev>
References: <160054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160054#issuecomment-1063919855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi fails on aarch64-linux 

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01
shrinking /nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01/lib/libre2.so.9.0.0
strip is /nix/store/8wwqp5phmra2jwrm0j6mvr1kdi7s7g8v-gcc-wrapper-9.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01/lib 
patching script interpreter paths in /nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01
checking for references to /build/ in /nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01...
running install tests
installcheck flags: -j64 -l64 SHELL=/nix/store/5a50a0gjsznslppq3wk4bvyg9bmfj4l5-bash-5.1-p12/bin/bash testinstall
cp: cannot create regular file 'obj/testinstall.cc': File exists
make: *** [Makefile:334: static-testinstall] Error 1
make: *** Waiting for unfinished jobs....
(cd obj && g++ testinstall.cc -o shared-testinstall -pthread -I/nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01/include -O3 -g -pthread -L/nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01/lib -lre2  )
LD_LIBRARY_PATH="/nix/store/bmifv173i6vfql2ynv6qqxifykw4a7xz-re2-2022-02-01/lib:" obj/shared-testinstall
PASS
error: builder for '/nix/store/5r0c3dax4mx7ayw9szffdkbpkaa4nygh-re2-2022-02-01.drv' failed with exit code 2;
```
