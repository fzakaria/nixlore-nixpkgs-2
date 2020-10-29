From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.6.0 -> 1.6.2
Date: Thu, 29 Oct 2020 19:01:47 +0000
Message-ID: <102057.c718958120@nixpkgs.nixlore.dev>
In-Reply-To: <102057@nixpkgs.nixlore.dev>
References: <102057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102057#issuecomment-718958120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102057` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fluent-bit
```
[  7%] Performing install step for 'onigmo'
Making install in .
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/mkdir -p '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/bin'
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c onigmo-config '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/bin'
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/mkdir -p '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib'
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/mkdir -p '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/include'
 /nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c   libonigmo.la '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib'
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/mkdir -p '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib/pkgconfig'
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c -m 644 onigmo.h onigmognu.h onigmoposix.h '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/include'
 /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c -m 644 onigmo.pc '/tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib/pkgconfig'
libtool: install: /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c .libs/libonigmo.lai /tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib/libonigmo.la
libtool: install: /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c .libs/libonigmo.a /tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib/libonigmo.a
libtool: install: chmod 644 /tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib/libonigmo.a
libtool: install: ranlib /tmp/nix-build-fluent-bit-1.6.2.drv-0/source/build/lib/libonigmo.a
Making install in sample
[  7%] Completed 'onigmo'
[  7%] Built target onigmo
[  7%] Linking C static library ../../library/libsqlite3.a
[  7%] Built target sqlite3
make: *** [Makefile:171: all] Error 2
```
