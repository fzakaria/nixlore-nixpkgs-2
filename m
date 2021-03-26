From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.manhole: 1.6.0 -> 1.7.0
Date: Fri, 26 Mar 2021 15:20:59 +0000
Message-ID: <117700.c808302462@nixpkgs.nixlore.dev>
In-Reply-To: <117700@nixpkgs.nixlore.dev>
References: <117700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117700#issuecomment-808302462
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117700` at a734bd37 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- grab-site

  2 packages built successfully:

- python38Packages.manhole
- python39Packages.manhole

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/manhole/default.nix:43:0:
```
   |
43 |     description = "Debugging manhole for Python applications";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/manhole/default.nix:1:8:
```
  |
1 | { lib, stdenv
  |        ^
```
--------

Result of `nixpkgs-review pr 117700` at a734bd37 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- grab-site
- python38Packages.manhole
- python39Packages.manhole

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/manhole/default.nix:43:0:
```
   |
43 |     description = "Debugging manhole for Python applications";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/manhole/default.nix:1:8:
```
  |
1 | { lib, stdenv
  |        ^
```
