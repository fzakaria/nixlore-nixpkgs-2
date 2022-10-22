From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Sat, 22 Oct 2022 13:01:29 +0000
Message-ID: <196994.c1287784934@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1287784934
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 196994` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

14 packages built:

- jpsxdec
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-still-unwrapped
- openlp
- openlpFull
- paperwork
- python310Packages.paperwork-backend
- python310Packages.paperwork-shell
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- unoconv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libreoffice-fresh:

got build log for '/nix/store/2wcpxm5bzm7x5i8z6vp25iw7286f5f5s-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-fresh’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-fresh-unwrapped:

got build log for '/nix/store/cskan1qqyv97q7l4i679a0srvbd1dvc9-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-fresh-unwrapped’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice:

got build log for '/nix/store/2g7vb8hrg9771bvrn13sxbhbqc42dh0m-libreoffice-7.3.6.2' from 'daemon'
When evaluating attribute ‘libreoffice’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-qt:

got build log for '/nix/store/8970kx56pqwva83vlhbdpyd46fxw26gc-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-qt’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-still-unwrapped:

got build log for '/nix/store/50flyy9656nldddywd8k7v9j2px4451m-libreoffice-7.3.6.2' from 'daemon'
When evaluating attribute ‘libreoffice-still-unwrapped’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
unoconv:

got build log for '/nix/store/z1rm1k3cqw36kpn9h4nnhnh9kgwvwnkb-unoconv-0.9.0' from 'daemon'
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
