From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.angr: 9.0.6885 -> 9.0.7491
Date: Thu, 20 May 2021 22:24:35 +0000
Message-ID: <123838.c845520152@nixpkgs.nixlore.dev>
In-Reply-To: <123838@nixpkgs.nixlore.dev>
References: <123838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123838#issuecomment-845520152
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123838` at 11788b82 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python38Packages.ailment
- python38Packages.angr
- python38Packages.angrop
- python38Packages.cle
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.angr
- python39Packages.angrop
- python39Packages.cle
- python39Packages.pyvex

  6 packages built successfully:

- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.pysmt
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.pysmt

  2 suggestions:

- warning: unused-argument

Unused argument: `wheel`.
Near pkgs/development/python-modules/pysmt/default.nix:4:3:
```
  |
4 | , wheel
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
--------

Result of `nixpkgs-review pr 123838` at 11788b82 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- python38Packages.ailment
- python38Packages.angr
- python38Packages.angrop
- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.cle
- python38Packages.pysmt
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.angr
- python39Packages.angrop
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.cle
- python39Packages.pysmt
- python39Packages.pyvex

  2 suggestions:

- warning: unused-argument

Unused argument: `wheel`.
Near pkgs/development/python-modules/pysmt/default.nix:4:3:
```
  |
4 | , wheel
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
