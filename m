From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pythondialog: 3.5.1 -> 3.5.2
Date: Wed, 25 Aug 2021 02:13:23 +0000
Message-ID: <135388.c905114448@nixpkgs.nixlore.dev>
In-Reply-To: <135388@nixpkgs.nixlore.dev>
References: <135388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135388#issuecomment-905114448
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135388` at b2911425 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- protonvpn-cli
- protonvpn-gui
- python38Packages.pythondialog
- python39Packages.pythondialog

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pythondialog/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ':/bin:/usr/bin' doesn't match anything in file 'dialog.py'
Near pkgs/development/python-modules/pythondialog/default.nix:22:0:
```
   |
22 |     description = "A Python interface to the UNIX dialog utility and mostly-compatible programs";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pythondialog/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pythondialog/default.nix:22:0:
```
   |
22 |     description = "A Python interface to the UNIX dialog utility and mostly-compatible programs";
   | ^
```
--------

Result of `nixpkgs-review pr 135388` at b2911425 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- protonvpn-cli
- protonvpn-gui
- python38Packages.pythondialog
- python39Packages.pythondialog

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pythondialog/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pythondialog/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pythondialog/default.nix:22:0:
```
   |
22 |     description = "A Python interface to the UNIX dialog utility and mostly-compatible programs";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ':/bin:/usr/bin' doesn't match anything in file 'dialog.py'
Near pkgs/development/python-modules/pythondialog/default.nix:22:0:
```
   |
22 |     description = "A Python interface to the UNIX dialog utility and mostly-compatible programs";
   | ^
```
