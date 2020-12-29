From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: fixup static build
Date: Tue, 29 Dec 2020 02:48:18 +0000
Message-ID: <96024.c751927161@nixpkgs.nixlore.dev>
In-Reply-To: <96024@nixpkgs.nixlore.dev>
References: <96024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96024#issuecomment-751927161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A pkgsStatic.cryptsetup

checking for x86_64-unknown-linux-musl-ld option to reload object files... -r
checking for x86_64-unknown-linux-musl-objdump... x86_64-unknown-linux-musl-objdump
checking how to recognize dependent libraries... pass_all
checking for x86_64-unknown-linux-musl-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for x86_64-unknown-linux-musl-ar... x86_64-unknown-linux-musl-ar
/nix/store/f7b0y2q80kgnqjkjmh7cng048wsy6mw9-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /build/audit-2.8.5/auparse/.libs/libauparse.a(auditd-config.o): in function `clear_config':
/build/audit-2.8.5/auparse/auditd-config.c:74: multiple definition of `clear_config'; auditd-auditd-config.o:/build/audit-2.8.5/src/auditd-config.c:277: first defined here
/nix/store/f7b0y2q80kgnqjkjmh7cng048wsy6mw9-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /build/audit-2.8.5/auparse/.libs/libauparse.a(auditd-config.o): in function `free_config':
/build/audit-2.8.5/auparse/auditd-config.c:329: multiple definition of `free_config'; auditd-auditd-config.o:/build/audit-2.8.5/src/auditd-config.c:1855: first defined here
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:580: auditd] Error 1
make[3]: Leaving directory '/build/audit-2.8.5/src'
make[2]: *** [Makefile:828: all-recursive] Error 1
make[2]: Leaving directory '/build/audit-2.8.5/src'
make[1]: *** [Makefile:470: all-recursive] Error 1
make[1]: Leaving directory '/build/audit-2.8.5'
make: *** [Makefile:402: all] Error 2
checking for archiver @FILE support... @
checking for x86_64-unknown-linux-musl-strip... (cached) x86_64-unknown-linux-musl-strip
checking for x86_64-unknown-linux-musl-ranlib... x86_64-unknown-linux-musl-ranlib
builder for '/nix/store/5d0g0l0g7lbpnra8zg8h15cvsvd3fy7x-audit-2.8.5-x86_64-unknown-linux-musl.drv' failed with exit code 2
building '/nix/store/n3x9xq42z22p2rncb5v5vizq7blxvby8-db-4.8.30-x86_64-unknown-linux-musl.drv'...
cannot build derivation '/nix/store/dvz8jh9lg6wz5wyczb4lrnxzqxd40bc6-systemd-minimal-247.2-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
building '/nix/store/shaab5ajmdzj8kqjnbrsxmap1655bk9h-gettext-0.21-x86_64-unknown-linux-musl.drv'...
cannot build derivation '/nix/store/9ha97q32ihhsa3imycb65v64ps8ph0dx-lvm2-2.03.10-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
building '/nix/store/y9hccgjslfri5mfqvif3j776nqwj5vsv-popt-1.16-x86_64-unknown-linux-musl.drv'...
cannot build derivation '/nix/store/qx0nkdd8c5nja8pmf3a4dh4ym842n5xk-cryptsetup-2.3.4-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
```
