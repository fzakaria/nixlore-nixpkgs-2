From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-still: 7.3.6.2 -> 7.3.7.2
Date: Fri, 04 Nov 2022 07:34:20 +0000
Message-ID: <199422.c1303072313@nixpkgs.nixlore.dev>
In-Reply-To: <199422@nixpkgs.nixlore.dev>
References: <199422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199422#issuecomment-1303072313
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 199422` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

9 packages built:

- jpsxdec
- libreoffice (libreoffice-still)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- paperwork
- python310Packages.paperwork-backend
- python310Packages.paperwork-shell
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- unoconv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libreoffice:

got build log for '/nix/store/4xzslgdi844ydak8cym6yx9isa0gncah-libreoffice-7.3.7.2' from 'daemon'
When evaluating attribute ‘libreoffice’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-unwrapped:

got build log for '/nix/store/vw45hzxnq6daxvzwzgyg7ppnijh4g7wq-libreoffice-7.3.7.2' from 'daemon'
When evaluating attribute ‘libreoffice-unwrapped’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
unoconv:

got build log for '/nix/store/5f8di2d14a9xrb13ipkgzh3n4f30k3by-unoconv-0.9.0' from 'daemon'
When evaluating attribute ‘unoconv’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/text/unoconv/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
