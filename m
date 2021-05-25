From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Tue, 25 May 2021 14:31:30 +0000
Message-ID: <124372.c847920401@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-847920401
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/zaksdvslqssn7qlbif5qgvpq0h1f111x-font-bh-lucidatypewriter-100dpi-1.0.3.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/w1hzp0nsyskhgzbipx3l8r3ncxg6dkpb-font-bh-lucidatypewriter-100dpi-1.0.3.tar.bz2
       > source root is font-bh-lucidatypewriter-100dpi-1.0.3
       > setting SOURCE_DATE_EPOCH to timestamp 1289851816 of file font-bh-lucidatypewriter-100dpi-1.0.3/INSTALL
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/j12wlka8vvl4f60ilvzly23scq6qpxa7-font-bh-lucidatypewriter-100dpi-1.0.3 --with-fontrootdir=\$\(out\)/lib/X11/fonts
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/zaksdvslqssn7qlbif5qgvpq0h1f111x-font-bh-lucidatypewriter-100dpi-1.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/a56q6gp810cq73n5q8bmmvq8y6i7na3y-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3flz8brrnx67bfhx91bcgdbns089qmja-xserver.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wqy9vsp218663by2jkw6zvqlj6a3ff3l-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j9vv7py6k7nh15jk14dlijyvjkznvkhg-unit-display-manager.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l0hdjmk4ilhwraxxiqs4izhi5an5k902-fontconfig-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d50y561p5zxmyj8p9dn74bg2g2n7id2y-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9g4sap0qr07iyb6hrq2cjvq4ascvhkm3-nixos-system-desktop-21.11.20210524.ea7d4aa.drv' failed to build
error: 1 dependencies of derivation '/nix/store/928wvxvqi56k0q7wvfrg3mj299wn3av4-activatable-nixos-system-desktop-21.11.20210524.ea7d4aa.drv' failed to build
🚀 ❌ [deploy] [ERROR] Failed to push profile: Nix build command resulted in a bad exit code: Some(1)
```
