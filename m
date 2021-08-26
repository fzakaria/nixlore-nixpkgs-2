From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cfgv: 3.3.0 -> 3.3.1
Date: Thu, 26 Aug 2021 09:16:58 +0000
Message-ID: <135737.c906237571@nixpkgs.nixlore.dev>
In-Reply-To: <135737@nixpkgs.nixlore.dev>
References: <135737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135737#issuecomment-906237571
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135737` at c5b90ed4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pre-commit (python39Packages.pre-commit)
- python38Packages.cfgv
- python38Packages.pre-commit
- python39Packages.cfgv
- wlc

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cfgv/default.nix:19:0:
```
   |
19 |     description = "Validate configuration and produce human readable error messages";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cfgv/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 135737` at c5b90ed4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pre-commit (python39Packages.pre-commit)
- python38Packages.cfgv
- python38Packages.pre-commit
- python39Packages.cfgv
- wlc

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cfgv/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cfgv/default.nix:19:0:
```
   |
19 |     description = "Validate configuration and produce human readable error messages";
   | ^
```
