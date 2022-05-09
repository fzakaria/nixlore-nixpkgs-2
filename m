From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: fix build, python3Packages.weasyprint:
Date: Mon, 09 May 2022 12:21:06 +0000
Message-ID: <172180.c1121028155@nixpkgs.nixlore.dev>
In-Reply-To: <172180@nixpkgs.nixlore.dev>
References: <172180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172180#issuecomment-1121028155
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 172180` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages failed to build and already failed to build on hydra master:

- alerta-server: log was empty
- cura: log was empty
- gns3-gui: log was empty
- gns3-server: log was empty
- home-assistant-component-tests.sentry: log was empty
- moodle-dl: log was empty
- moz-phab: log was empty
- netbox: log was empty
- octoprint: log was empty
- openai: log was empty
- python310Packages.dnachisel: log was empty
- python310Packages.flametree: log was empty
- python310Packages.trytond: log was empty
- python310Packages.weasyprint: log was empty
- python310Packages.xml2rfc: log was empty
- python39Packages.django-rq: log was empty
- python39Packages.dnachisel: log was empty
- python39Packages.flametree: log was empty
- python39Packages.sentry-sdk: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-loggers: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty
- trytond: log was empty
- python39Packages.wandb: log was empty
- python39Packages.weasyprint: log was empty
- xml2rfc: log was empty
- skytemple: log was empty
- sourcehut.metasrht: log was empty
- tribler: log was empty

  3 packages failed to build and are new build failures:

- (python39Packages.openai): log was empty
- (python39Packages.trytond): log was empty
- (python39Packages.xml2rfc): log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gns3-gui:

warning: unused-argument
Unused argument: `stable`.
Near pkgs/applications/networking/gns3/gui.nix:1:3:
```
  |
1 | { stable
  |   ^
```
warning: unused-argument
Unused argument: `mkOverride`.
Near pkgs/applications/networking/gns3/gui.nix:5:3:
```
  |
5 | , mkOverride
  |   ^
```
gns3-server:

warning: unused-argument
Unused argument: `stable`.
Near pkgs/applications/networking/gns3/server.nix:1:3:
```
  |
1 | { stable
  |   ^
```
warning: unused-argument
Unused argument: `mkOverride`.
Near pkgs/applications/networking/gns3/server.nix:5:3:
```
  |
5 | , mkOverride
  |   ^
```
home-assistant-component-tests.sentry:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
python310Packages.weasyprint:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/weasyprint/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
python39Packages.sentry-sdk:

warning: unused-argument
Unused argument: `iana-etc`.
Near pkgs/development/python-modules/sentry-sdk/default.nix:20:3:
```
   |
20 | , iana-etc
   |   ^
```
warning: unused-argument
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/sentry-sdk/default.nix:21:3:
```
   |
21 | , isPy3k
   |   ^
```
warning: unused-argument
Unused argument: `libredirect`.
Near pkgs/development/python-modules/sentry-sdk/default.nix:23:3:
```
   |
23 | , libredirect
   |   ^
```
python39Packages.spacy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy/default.nix:94:5:
```
   |
94 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.spacy-loggers:

warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/python-modules/spacy-loggers/default.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
python39Packages.spacy-transformers:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy-transformers/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.weasyprint:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/weasyprint/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
