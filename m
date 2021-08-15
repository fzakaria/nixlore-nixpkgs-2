From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.doc8: 0.8.1 -> 0.9.0
Date: Sun, 15 Aug 2021 12:18:18 +0000
Message-ID: <134120.c899042090@nixpkgs.nixlore.dev>
In-Reply-To: <134120@nixpkgs.nixlore.dev>
References: <134120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134120#issuecomment-899042090
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134120` at 92754bdc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.doc8
- python39Packages.doc8

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/doc8/default.nix:35:0:
```
   |
35 |     description = "Style checker for Sphinx (or other) RST documentation";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/doc8/default.nix:34:3:
```
   |
34 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 134120` at 92754bdc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.doc8
- python39Packages.doc8

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/doc8/default.nix:34:3:
```
   |
34 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/doc8/default.nix:35:0:
```
   |
35 |     description = "Style checker for Sphinx (or other) RST documentation";
   | ^
```
