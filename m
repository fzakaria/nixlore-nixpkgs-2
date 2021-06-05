From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.10.5 -> 2.12.6
Date: Sat, 05 Jun 2021 15:25:20 +0000
Message-ID: <125797.c855255353@nixpkgs.nixlore.dev>
In-Reply-To: <125797@nixpkgs.nixlore.dev>
References: <125797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125797#issuecomment-855255353
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, didn't see that there was a `2.12.6` version, which builds just fine on newer kernels.

```
  INSTALL /build/lttng-modules-2.12.6/tests/lttng-test.ko
  DEPMOD  5.12.7
Warning: modules_install: missing 'System.map' file. Skipping depmod.
make[1]: Leaving directory '/nix/store/qnwxscgnzk2yhdh3ikhavza8k1b2vacd-linux-5.12.7-dev/lib/modules/5.12.7/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9qh0w8v2m5qkqca6sc6qzygar3ydng6j-lttng-modules-5.12.7-2.12.6
strip is /nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qh0w8v2m5qkqca6sc6qzygar3ydng6j-lttng-modules-5.12.7-2.12.6/lib
patching script interpreter paths in /nix/store/9qh0w8v2m5qkqca6sc6qzygar3ydng6j-lttng-modules-5.12.7-2.12.6
checking for references to /build/ in /nix/store/9qh0w8v2m5qkqca6sc6qzygar3ydng6j-lttng-modules-5.12.7-2.12.6...
/nix/store/9qh0w8v2m5qkqca6sc6qzygar3ydng6j-lttng-modules-5.12.7-2.12.6
```
