From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.owslib: 0.21.0 -> 0.23.0
Date: Fri, 26 Mar 2021 16:11:28 +0000
Message-ID: <117704.c808339398@nixpkgs.nixlore.dev>
In-Reply-To: <117704@nixpkgs.nixlore.dev>
References: <117704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117704#issuecomment-808339398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117704` at e4c65e1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.cartopy
- python39Packages.cartopy

  2 packages skipped due to time constraints:

- qgis
- qgis-unwrapped

  2 packages built successfully:

- python38Packages.owslib
- python39Packages.owslib

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/owslib/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/owslib/default.nix:18:0:
```
   |
18 |     description = "client for Open Geospatial Consortium web service interface standards";
   | ^
```
--------

Result of `nixpkgs-review pr 117704` at e4c65e1b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.cartopy
- python39Packages.cartopy

  2 packages skipped due to time constraints:

- qgis
- qgis-unwrapped

  2 packages built successfully:

- python38Packages.owslib
- python39Packages.owslib

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/owslib/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/owslib/default.nix:18:0:
```
   |
18 |     description = "client for Open Geospatial Consortium web service interface standards";
   | ^
```
