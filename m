From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] Patray: Yet another tray pulseaudio frontend
Date: Fri, 28 May 2021 20:44:27 +0000
Message-ID: <124788.c850660846@nixpkgs.nixlore.dev>
In-Reply-To: <124788@nixpkgs.nixlore.dev>
References: <124788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124788#issuecomment-850660846
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124788` at c289c1dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  31 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- fava
- gcalcli
- git-annex-remote-googledrive
- home-assistant
- kmymoney
- ledger2beancount
- lieer
- patray
- python38Packages.beancount_docverif
- python38Packages.cock
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-python-client
- python38Packages.oauthenticator
- python38Packages.pydrive
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.cock
- python39Packages.drivelib
- python39Packages.goobook
- python39Packages.google-api-python-client
- python39Packages.oauthenticator
- python39Packages.pydrive
- python39Packages.weboob
- python39Packages.woob

  5 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/cock/default.nix:16:0:
```
   |
16 |     description = "Configuration file with click";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cock/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/cock/default.nix:1:47:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, locale, pytestCheckHook, click, sortedcontainers, pyyaml }:
  |                                               ^
```
- warning: unused-argument

Unused argument: `locale`.
Near pkgs/development/python-modules/cock/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, locale, pytestCheckHook, click, sortedcontainers, pyyaml }:
  |                                       ^
```
