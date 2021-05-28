From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Fri, 28 May 2021 09:24:58 +0000
Message-ID: <124372.c850282728@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-850282728
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem still exists:
```
builder for '/nix/store/nx7dmi81c9i8xdhj0h8nlvcwrsrivb94-font-bh-100dpi-1.0.3.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/530vs01d6ig2yvzay2fn1c9jklpj9bfc-font-bh-100dpi-1.0.3.tar.bz2
       > source root is font-bh-100dpi-1.0.3
       > setting SOURCE_DATE_EPOCH to timestamp 1289851218 of file font-bh-100dpi-1.0.3/INSTALL
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/wnq6nzlg2zixlfiz7yw3vncdrvp530g4-font-bh-100dpi-1.0.3 --with-fontrootdir=\$\(out\)/lib/X11/fonts
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/nx7dmi81c9i8xdhj0h8nlvcwrsrivb94-font-bh-100dpi-1.0.3.drv'.
error: builder for '/nix/store/frna3l0pslpjnc66k0dczvcd9ypvrsxp-font-bh-lucidatypewriter-100dpi-1.0.3.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/w1hzp0nsyskhgzbipx3l8r3ncxg6dkpb-font-bh-lucidatypewriter-100dpi-1.0.3.tar.bz2
       > source root is font-bh-lucidatypewriter-100dpi-1.0.3
       > setting SOURCE_DATE_EPOCH to timestamp 1289851816 of file font-bh-lucidatypewriter-100dpi-1.0.3/INSTALL
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/j12wlka8vvl4f60ilvzly23scq6qpxa7-font-bh-lucidatypewriter-100dpi-1.0.3 --with-fontrootdir=\$\(out\)/lib/X11/fonts
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/frna3l0pslpjnc66k0dczvcd9ypvrsxp-font-bh-lucidatypewriter-100dpi-1.0.3.drv'.
```
