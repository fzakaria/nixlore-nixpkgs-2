From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Thu, 30 Mar 2023 22:04:36 +0000
Message-ID: <218587.c1491022791@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#issuecomment-1491022791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 218587` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

36 packages built:

- python310Packages.azure-mgmt-frontdoor
- python310Packages.azure-mgmt-frontdoor.dist
- python310Packages.django-pattern-library
- python310Packages.django-pattern-library.dist
- python310Packages.draftjs-exporter
- python310Packages.draftjs-exporter.dist
- python310Packages.l18n
- python310Packages.l18n.dist
- python310Packages.permissionedforms
- python310Packages.permissionedforms.dist
- python310Packages.telepath
- python310Packages.telepath.dist
- python310Packages.wagtail
- python310Packages.wagtail-factories
- python310Packages.wagtail-factories.dist
- python310Packages.wagtail-localize
- python310Packages.wagtail-localize.dist
- python310Packages.wagtail.dist
- python311Packages.azure-mgmt-frontdoor
- python311Packages.azure-mgmt-frontdoor.dist
- python311Packages.django-pattern-library
- python311Packages.django-pattern-library.dist
- python311Packages.draftjs-exporter
- python311Packages.draftjs-exporter.dist
- python311Packages.l18n
- python311Packages.l18n.dist
- python311Packages.permissionedforms
- python311Packages.permissionedforms.dist
- python311Packages.telepath
- python311Packages.telepath.dist
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-factories.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist
- python311Packages.wagtail.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.l18n.dist:

got build log for '/nix/store/szfi84x0yl5601rp8jh7h0liyzajl50h-python3.10-l18n-2021.3-dist' from 'daemon'
When evaluating attribute ‘python310Packages.l18n.dist’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/l18n/default.nix:24:
```
   |
24 |     description = "Locale internationalization package";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
warning: unused-argument
Unused argument: `django`.
Near pkgs/development/python-modules/l18n/default.nix:2:3:
```
  |
2 | , django
  |   ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/development/python-modules/l18n/default.nix:3:3:
```
  |
3 | , fetchFromGitHub
  |   ^
```
python310Packages.l18n:

got build log for '/nix/store/rv0kk47x22v220pnpbx5b5517gwqydk2-python3.10-l18n-2021.3' from 'daemon'
When evaluating attribute ‘python310Packages.l18n’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/l18n/default.nix:24:
```
   |
24 |     description = "Locale internationalization package";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
warning: unused-argument
Unused argument: `django`.
Near pkgs/development/python-modules/l18n/default.nix:2:3:
```
  |
2 | , django
  |   ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/development/python-modules/l18n/default.nix:3:3:
```
  |
3 | , fetchFromGitHub
  |   ^
```
python311Packages.l18n.dist:

got build log for '/nix/store/jxzjiilhaacwx860y64inzjvdvi0s95g-python3.11-l18n-2021.3-dist' from 'daemon'
When evaluating attribute ‘python311Packages.l18n.dist’:
warning: unused-argument
Unused argument: `django`.
Near pkgs/development/python-modules/l18n/default.nix:2:3:
```
  |
2 | , django
  |   ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/development/python-modules/l18n/default.nix:3:3:
```
  |
3 | , fetchFromGitHub
  |   ^
```
python311Packages.l18n:

got build log for '/nix/store/j4j1i7s43gpvcccnf5skw5v7f4506i8s-python3.11-l18n-2021.3' from 'daemon'
When evaluating attribute ‘python311Packages.l18n’:
warning: unused-argument
Unused argument: `django`.
Near pkgs/development/python-modules/l18n/default.nix:2:3:
```
  |
2 | , django
  |   ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/development/python-modules/l18n/default.nix:3:3:
```
  |
3 | , fetchFromGitHub
  |   ^
```
