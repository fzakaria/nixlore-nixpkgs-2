From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.coveralls: 3.1.0 -> 3.2.0
Date: Fri, 13 Aug 2021 22:34:14 +0000
Message-ID: <133800.c898753090@nixpkgs.nixlore.dev>
In-Reply-To: <133800@nixpkgs.nixlore.dev>
References: <133800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133800#issuecomment-898753090
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133800` at db81b537 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- git-annex-remote-googledrive
- opsdroid
- python38Packages.casbin
- python38Packages.coveralls
- python38Packages.drivelib
- python38Packages.expiringdict
- python38Packages.pycron
- python39Packages.casbin
- python39Packages.coveralls
- python39Packages.drivelib
- python39Packages.expiringdict
- python39Packages.pycron

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/coveralls/default.nix:57:0:
```
   |
57 |     description = "Show coverage stats online via coveralls.io";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/coveralls/default.nix:56:3:
```
   |
56 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 133800` at db81b537 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- git-annex-remote-googledrive
- opsdroid
- python38Packages.casbin
- python38Packages.coveralls
- python38Packages.drivelib
- python38Packages.expiringdict
- python38Packages.pycron
- python39Packages.casbin
- python39Packages.coveralls
- python39Packages.drivelib
- python39Packages.expiringdict
- python39Packages.pycron

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/coveralls/default.nix:57:0:
```
   |
57 |     description = "Show coverage stats online via coveralls.io";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/coveralls/default.nix:56:3:
```
   |
56 |   meta = {
   |   ^
```
