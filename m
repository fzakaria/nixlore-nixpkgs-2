From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perl fails to cross-compile from macOS
Date: Thu, 25 Feb 2021 16:54:55 +0000
Message-ID: <113985.c786048398@nixpkgs.nixlore.dev>
In-Reply-To: <113985@nixpkgs.nixlore.dev>
References: <113985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113985#issuecomment-786048398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
make[1]: Leaving directory '/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-coreutils-8.32-armv6l-unknown-linux-gnueabihf.drv-0/coreutils-8.32'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf
shrinking /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf/bin/coreutils
shrinking /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf/libexec/coreutils/libstdbuf.so
armv6l-unknown-linux-gnueabihf-strip is /nix/store/b3yydjvv0rcfnr185493axc1dkkygn6g-armv6l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv6l-unknown-linux-gnueabihf-strip
stripping (with command armv6l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf/libexec  /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf/bin
patching script interpreter paths in /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf
checking for references to /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-coreutils-8.32-armv6l-unknown-linux-gnueabihf.drv-0/ in /nix/store/4ajc7vcrin9dg8qmvczrxp696fj37hbj-coreutils-8.32-armv6l-unknown-linux-gnueabihf...
shrinking RPATHs of ELF executables and libraries in /nix/store/phxry1y1vcg8wkaqys41hhg567jilkga-coreutils-8.32-armv6l-unknown-linux-gnueabihf-info
armv6l-unknown-linux-gnueabihf-strip is /nix/store/b3yydjvv0rcfnr185493axc1dkkygn6g-armv6l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/phxry1y1vcg8wkaqys41hhg567jilkga-coreutils-8.32-armv6l-unknown-linux-gnueabihf-info
checking for references to /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-coreutils-8.32-armv6l-unknown-linux-gnueabihf.drv-0/ in /nix/store/phxry1y1vcg8wkaqys41hhg567jilkga-coreutils-8.32-armv6l-unknown-linux-gnueabihf-info...
building '/nix/store/rp92nrgini7g8dwd3q2d4xag77my97mi-perl-5.32.0-armv6l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/bl6b2p0aw8phljjn0s3xzyghbbzawl2r-perl-5.32.0.tar.gz
source root is perl-5.32.0
unpacking source archive /nix/store/pzwzr28mj1h6x49smrb2jp8ayjv5p4ir-4c55233ae95a6aef4d93291fe8ad12709b11e575.tar.gz
setting SOURCE_DATE_EPOCH to timestamp 1592671121 of file perl-5.32.0/pod/perlhist.pod
patching sources
applying patch /nix/store/62lrnnknqh7yccm673cklhh1h58ayi3b-no-sys-dirs-5.31.patch
patching file Configure
Hunk #1 FAILED at 108.
Hunk #2 FAILED at 1435.
Hunk #3 FAILED at 1450.
Hunk #4 FAILED at 1495.
Hunk #5 FAILED at 2553.
Hunk #6 FAILED at 5049.
Hunk #7 FAILED at 8877.
Hunk #8 FAILED at 21027.
8 out of 8 hunks FAILED -- saving rejects to file Configure.rej
patching file ext/Errno/Errno_pm.PL
patching file hints/freebsd.sh
patching file hints/linux.sh
builder for '/nix/store/rp92nrgini7g8dwd3q2d4xag77my97mi-perl-5.32.0-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/rp92nrgini7g8dwd3q2d4xag77my97mi-perl-5.32.0-armv6l-unknown-linux-gnueabihf.drv' failed
┏━ Currently building:
┃ ▶ perl-5.32.0-armv6l-unknown-linux-gnueabihf ⏲ 00:00:04
┣━━━ Builds                │ Downloads     │
┗━ 𝚺  ▶   1 │ ✔ 180 │⏳   0 │ ⬇ 199 │⏳   0 │ ⏲ 05:52:20
```
