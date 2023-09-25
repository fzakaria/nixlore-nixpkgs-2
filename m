From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.drf-spectacular-sidecar: 2023.3.1 -> 2023.9.1
Date: Mon, 25 Sep 2023 19:52:52 +0000
Message-ID: <257307.c1734371205@nixpkgs.nixlore.dev>
In-Reply-To: <257307@nixpkgs.nixlore.dev>
References: <257307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257307#issuecomment-1734371205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 257307` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- netbox_3_3

12 packages built:

- baserow
- baserow.dist
- netbox
- peering-manager
- python310Packages.drf-spectacular
- python310Packages.drf-spectacular-sidecar
- python310Packages.drf-spectacular-sidecar.dist
- python310Packages.drf-spectacular.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular-sidecar
- python311Packages.drf-spectacular-sidecar.dist
- python311Packages.drf-spectacular.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.drf-spectacular.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/np9n264ibzi0zjw4ymfxf9nn148d4ka6-python3.10-drf-spectacular-0.26.5-dist' from 'daemon'
When evaluating attribute ‘python310Packages.drf-spectacular.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular/default.nix:81:5:
```
   |
81 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.drf-spectacular:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/amgm5i208kwajwa0dcm2dacq8rld1kq8-python3.10-drf-spectacular-0.26.5' from 'daemon'
When evaluating attribute ‘python310Packages.drf-spectacular’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular/default.nix:81:5:
```
   |
81 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.drf-spectacular-sidecar.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/c7msl7ln02igk92x1ca8d5pc9qbnsaph-python3.10-drf-spectacular-sidecar-2023.9.1-dist' from 'daemon'
When evaluating attribute ‘python310Packages.drf-spectacular-sidecar.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular-sidecar/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.drf-spectacular-sidecar:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/zvddsj3fmnasrsc9zyh630fzjznx961y-python3.10-drf-spectacular-sidecar-2023.9.1' from 'daemon'
When evaluating attribute ‘python310Packages.drf-spectacular-sidecar’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular-sidecar/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.drf-spectacular.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/qpcjwabc4glclaz6mz8v87q7ad6d9spi-python3.11-drf-spectacular-0.26.5-dist' from 'daemon'
When evaluating attribute ‘python311Packages.drf-spectacular.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular/default.nix:81:5:
```
   |
81 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.drf-spectacular:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/9clli2hg40l98wafb3jzw72l3yc67cx9-python3.11-drf-spectacular-0.26.5' from 'daemon'
When evaluating attribute ‘python311Packages.drf-spectacular’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular/default.nix:81:5:
```
   |
81 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.drf-spectacular-sidecar.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/cv3d9n2638mpwgz7wwqgs5ga0hg346rh-python3.11-drf-spectacular-sidecar-2023.9.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.drf-spectacular-sidecar.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular-sidecar/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.drf-spectacular-sidecar:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/znl3ji0qpaczb7j6rcbixjfbnrv2lgcf-python3.11-drf-spectacular-sidecar-2023.9.1' from 'daemon'
When evaluating attribute ‘python311Packages.drf-spectacular-sidecar’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/drf-spectacular-sidecar/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
