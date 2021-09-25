From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zodbpickle: 2.0.0 -> 2.1.0
Date: Sat, 25 Sep 2021 09:38:20 +0000
Message-ID: <139397.c927095680@nixpkgs.nixlore.dev>
In-Reply-To: <139397@nixpkgs.nixlore.dev>
References: <139397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139397#issuecomment-927095680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139397` at 87744d16 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.zodb
- python38Packages.zodbpickle
- python39Packages.zodb
- python39Packages.zodbpickle
- vulnix

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/zodbpickle/default.nix:8:0:
```
  |
8 |   version = "2.1.0";
  | ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/zodbpickle/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zodbpickle/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 139397` at 87744d16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.zodb
- python38Packages.zodbpickle
- python39Packages.zodb
- python39Packages.zodbpickle
- vulnix

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zodbpickle/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/zodbpickle/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/zodbpickle/default.nix:8:0:
```
  |
8 |   version = "2.1.0";
  | ^
```
