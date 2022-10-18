From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Libreoffice-fresh: 7.3. 3.2 -> 7.4.2.3, libreoffice-still: 7.2.6.2 -> 7.3.6.2
Date: Tue, 18 Oct 2022 09:10:03 +0000
Message-ID: <196535.c1282065545@nixpkgs.nixlore.dev>
In-Reply-To: <196535@nixpkgs.nixlore.dev>
References: <196535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196535#issuecomment-1282065545
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 196535` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages built:

- jpsxdec
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- paperwork
- python310Packages.paperwork-backend
- python310Packages.paperwork-shell
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- unoconv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libreoffice-fresh:

got build log for '/nix/store/gzk7v5xysx1f9dysdbdkkg6r3s4d0p6x-libreoffice-7.4.2.3' from 'daemon'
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

got build log for '/nix/store/nx8kdvbchfislqn8djsliqazc3dd7xcr-libreoffice-7.4.2.3' from 'daemon'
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

got build log for '/nix/store/dw1i44d5cwzdx0jvkd99pmv27q4h22my-libreoffice-7.3.6.2' from 'daemon'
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

got build log for '/nix/store/fiqbgwr4b961k8g5vvxn1rfkij72zjg2-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-qt’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-unwrapped:

got build log for '/nix/store/nnjcr3ybgglr3c7x2nrvf359vyid0b6i-libreoffice-7.3.6.2' from 'daemon'
When evaluating attribute ‘libreoffice-unwrapped’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
