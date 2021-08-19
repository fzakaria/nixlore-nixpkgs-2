From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.qtawesome: 1.0.2 -> 1.0.3
Date: Thu, 19 Aug 2021 19:33:31 +0000
Message-ID: <134738.c902185023@nixpkgs.nixlore.dev>
In-Reply-To: <134738@nixpkgs.nixlore.dev>
References: <134738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134738#issuecomment-902185023
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134738` at 1b40521d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- cq-editor

  3 packages built successfully:

- python38Packages.qtawesome
- python38Packages.spyder
- python39Packages.qtawesome

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/qtawesome/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qtawesome/default.nix:24:0:
```
   |
24 |     description = "Iconic fonts in PyQt and PySide applications";
   | ^
```
--------

Result of `nixpkgs-review pr 134738` at 1b40521d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- cq-editor

  3 packages built successfully:

- python38Packages.qtawesome
- python38Packages.spyder
- python39Packages.qtawesome

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/qtawesome/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qtawesome/default.nix:24:0:
```
   |
24 |     description = "Iconic fonts in PyQt and PySide applications";
   | ^
```
