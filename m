From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 18:33:32 +0000
Message-ID: <129333.c874275116@nixpkgs.nixlore.dev>
In-Reply-To: <129333@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#issuecomment-874275116
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129333` at 7f727456 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- protonvpn-cli
- protonvpn-community-cli
- protonvpn-gui
- protonvpn-legacy-gui
- python38Packages.proton-client
- python38Packages.protonvpn-nm-lib
- python39Packages.proton-client
- python39Packages.protonvpn-nm-lib

  12 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/proton-client/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/protonvpn-nm-lib/default.nix:32:5:
```
   |
32 |     (
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/proton-client/default.nix:44:5:
```
   |
44 |     maintainers = [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/protonvpn-nm-lib/default.nix:64:5:
```
   |
64 |     maintainers = [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/proton-client/default.nix:27:5:
```
   |
27 |     (
   |     ^
```
- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/applications/networking/protonvpn-gui/default.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/protonvpn-nm-lib/default.nix:38:5:
```
   |
38 |     (
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/protonvpn-nm-lib/default.nix:63:5:
```
   |
63 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `pango`.
Near pkgs/applications/networking/protonvpn-legacy-gui/default.nix:2:66:
```
  |
2 | , python3Packages, wrapGAppsHook, protonvpn-community-cli, gtk3, pango
  |                                                                  ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/protonvpn-nm-lib/default.nix:61:0:
```
   |
61 |     description = "ProtonVPN NM Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/proton-client/default.nix:41:0:
```
   |
41 |     description = "Proton API Python Client";
   | ^
```
- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/applications/networking/protonvpn-cli/default.nix:4:3:
```
  |
4 | , callPackage
  |   ^
```
--------

Result of `nixpkgs-review pr 129333` at 96df7204 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- protonvpn-cli
- protonvpn-community-cli
- protonvpn-gui
- protonvpn-legacy-gui
- python38Packages.proton-client
- python38Packages.protonvpn-nm-lib
- python39Packages.proton-client
- python39Packages.protonvpn-nm-lib

  4 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/networking/protonvpn-cli/default.nix:38:0:
```
   |
38 |     description = "ProtonVPN Linux CLI";
   | ^
```
- warning: unused-argument

Unused argument: `pango`.
Near pkgs/applications/networking/protonvpn-legacy-gui/default.nix:2:66:
```
  |
2 | , python3Packages, wrapGAppsHook, protonvpn-community-cli, gtk3, pango
  |                                                                  ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/protonvpn-nm-lib/default.nix:63:0:
```
   |
63 |     description = "ProtonVPN NM Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/proton-client/default.nix:40:0:
```
   |
40 |     description = "Proton API Python Client";
   | ^
```
