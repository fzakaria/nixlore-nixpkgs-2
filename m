From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyopencl: 2021.2.2 -> 2021.2.6
Date: Tue, 24 Aug 2021 21:57:49 +0000
Message-ID: <135382.c905003866@nixpkgs.nixlore.dev>
In-Reply-To: <135382@nixpkgs.nixlore.dev>
References: <135382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135382#issuecomment-905003866
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135382` at 223eadd6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.loo-py
- python38Packages.pyopencl
- python38Packages.reikna
- python38Packages.sasmodels
- python39Packages.loo-py
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pytest>=2' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pyopencl/default.nix:49:0:
```
   |
49 |     description = "Python wrapper for OpenCL";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyopencl/default.nix:49:0:
```
   |
49 |     description = "Python wrapper for OpenCL";
   | ^
```
--------

Result of `nixpkgs-review pr 135382` at 223eadd6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.loo-py
- python38Packages.pyopencl
- python38Packages.reikna
- python38Packages.sasmodels
- python39Packages.loo-py
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyopencl/default.nix:49:0:
```
   |
49 |     description = "Python wrapper for OpenCL";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pytest>=2' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pyopencl/default.nix:49:0:
```
   |
49 |     description = "Python wrapper for OpenCL";
   | ^
```
