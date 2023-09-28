From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9base: init at unstable-2019-09-11
Date: Thu, 28 Sep 2023 14:47:39 +0000
Message-ID: <214932.c1739421053@nixpkgs.nixlore.dev>
In-Reply-To: <214932@nixpkgs.nixlore.dev>
References: <214932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214932#issuecomment-1739421053
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross compile for ppc64 worked

```
shrinking /nix/store/b7nr14qf6dwd2ngfflkfkn8gi0fawf8n-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11/bin/strings
checking for references to /build/ in /nix/store/b7nr14qf6dwd2ngfflkfkn8gi0fawf8n-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11...
patching script interpreter paths in /nix/store/b7nr14qf6dwd2ngfflkfkn8gi0fawf8n-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11
stripping (with command powerpc64-unknown-linux-gnuabielfv2-strip and flags -S -p) in  /nix/store/b7nr14qf6dwd2ngfflkfkn8gi0fawf8n-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11/lib /nix/store/b7nr14qf6dwd2ngfflkfkn8gi0fawf8n-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nzwgi0qlv3s7ki4h2d7fy5kxw6xfh42p-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-man
checking for references to /build/ in /nix/store/nzwgi0qlv3s7ki4h2d7fy5kxw6xfh42p-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-man...
gzipping man pages under /nix/store/nzwgi0qlv3s7ki4h2d7fy5kxw6xfh42p-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-man/share/man/
patching script interpreter paths in /nix/store/nzwgi0qlv3s7ki4h2d7fy5kxw6xfh42p-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-man
shrinking RPATHs of ELF executables and libraries in /nix/store/9s3kafk846nc9fzbv5r2c2chh1mql006-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-troff
checking for references to /build/ in /nix/store/9s3kafk846nc9fzbv5r2c2chh1mql006-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-troff...
patching script interpreter paths in /nix/store/9s3kafk846nc9fzbv5r2c2chh1mql006-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-troff
stripping (with command powerpc64-unknown-linux-gnuabielfv2-strip and flags -S -p) in  /nix/store/9s3kafk846nc9fzbv5r2c2chh1mql006-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11-troff/lib
/nix/store/b7nr14qf6dwd2ngfflkfkn8gi0fawf8n-9base-powerpc64-unknown-linux-gnuabielfv2-unstable-2019-09-11
$ file ./result/bin/rc
./result/bin/rc: ELF 64-bit MSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/lr0gzmkqqgjsw11kjsa7167rnvh54mqp-glibc-powerpc64-unknown-linux-gnuabielfv2-2.37-8/lib/ld64.so.2, for GNU/Linux 3.10.0, not stripped
```
