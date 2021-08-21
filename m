From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python38Packages.virtualenv-clone: 0.5.4 -> 0.5.6
Date: Sat, 21 Aug 2021 02:20:02 +0000
Message-ID: <134878.c903039260@nixpkgs.nixlore.dev>
In-Reply-To: <134878@nixpkgs.nixlore.dev>
References: <134878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134878#issuecomment-903039260
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134878` at bd28b13d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- pew
- pipenv
- python38Packages.virtualenv-clone
- python38Packages.virtualenvwrapper
- python39Packages.virtualenv-clone
- python39Packages.virtualenvwrapper

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/virtualenv-clone/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/virtualenv-clone/default.nix:25:0:
```
   |
25 |     description = "Script to clone virtualenvs";
   | ^
```
--------

Result of `nixpkgs-review pr 134878` at bd28b13d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- pew
- pipenv
- python38Packages.virtualenv-clone
- python38Packages.virtualenvwrapper
- python39Packages.virtualenv-clone
- python39Packages.virtualenvwrapper

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/virtualenv-clone/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/virtualenv-clone/default.nix:25:0:
```
   |
25 |     description = "Script to clone virtualenvs";
   | ^
```
