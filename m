From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diofant: 0.10.0 -> 0.12.0
Date: Sat, 03 Jul 2021 07:17:46 +0000
Message-ID: <129041.c873361168@nixpkgs.nixlore.dev>
In-Reply-To: <129041@nixpkgs.nixlore.dev>
References: <129041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129041#issuecomment-873361168
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129041` at 6a6601f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.datrie
- python38Packages.diofant
- python39Packages.datrie
- python39Packages.diofant
- snakemake

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/datrie/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/diofant/default.nix:39:0:
```
   |
39 |     description = "A Python CAS library";
   | ^
```
--------

Result of `nixpkgs-review pr 129041` at e6676e19 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.diofant
- python39Packages.diofant

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/diofant/default.nix:39:0:
```
   |
39 |     description = "A Python CAS library";
   | ^
```
