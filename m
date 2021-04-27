From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonModules.Nuitka: 0.6.8.4 -> 0.6.14.5
Date: Tue, 27 Apr 2021 10:46:39 +0000
Message-ID: <120843.c827508029@nixpkgs.nixlore.dev>
In-Reply-To: <120843@nixpkgs.nixlore.dev>
References: <120843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120843#issuecomment-827508029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120843` at 1570a965 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.Nuitka
- python39Packages.Nuitka

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nuitka/default.nix:45:3:
```
   |
45 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/nuitka/default.nix:46:0:
```
   |
46 |     description = "Python compiler with full language support and CPython compatibility";
   | ^
```
--------

Result of `nixpkgs-review pr 120843` at 1570a965 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.Nuitka
- python39Packages.Nuitka

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nuitka/default.nix:45:3:
```
   |
45 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/nuitka/default.nix:46:0:
```
   |
46 |     description = "Python compiler with full language support and CPython compatibility";
   | ^
```
