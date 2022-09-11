From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopencl: 2022.1.6 -> 2022.2.3
Date: Sun, 11 Sep 2022 14:13:15 +0000
Message-ID: <190519.c1242973885@nixpkgs.nixlore.dev>
In-Reply-To: <190519@nixpkgs.nixlore.dev>
References: <190519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190519#issuecomment-1242973885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 190519` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.loo-py
- python39Packages.loo-py

  1 package failed to build and already failed to build on hydra master:

- sasview: plain log <https://termbin.com/dr4p>

8 packages built:

- python310Packages.loopy
- python310Packages.pyopencl
- python310Packages.reikna
- python310Packages.sasmodels
- python39Packages.loopy
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.loopy:

got build log for '/nix/store/as2v6b1iyrdl7xv3w874z6c9qy0k2jc4-python3.10-loopy-2020.2.1' from 'daemon'
When evaluating attribute ‘python310Packages.loopy’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/loopy/default.nix:50:
```
   |
50 |     description = "A code generator for array-based code on CPUs and GPUs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.pyopencl:

got build log for '/nix/store/hvxh9q0fsvxn7pf46512rp6gr9xhv0d9-python3.10-pyopencl-2022.2.1' from 'daemon'
When evaluating attribute ‘python310Packages.pyopencl’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyopencl/default.nix:45:
```
   |
45 |     description = "Python wrapper for OpenCL";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.reikna:

got build log for '/nix/store/npkpag46m8rfy63a3438r4s6cncl7dlm-python3.10-reikna-0.7.6' from 'daemon'
When evaluating attribute ‘python310Packages.reikna’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/reikna/default.nix:37:
```
   |
37 |     description = "GPGPU algorithms for PyCUDA and PyOpenCL";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.loopy:

got build log for '/nix/store/vl4hlk93i5dcprwyl0s7ai6d82mkh235-python3.9-loopy-2020.2.1' from 'daemon'
When evaluating attribute ‘python39Packages.loopy’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/loopy/default.nix:50:
```
   |
50 |     description = "A code generator for array-based code on CPUs and GPUs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pyopencl:

got build log for '/nix/store/k4jv4i3p3x0xh95m5py7y4alhbddi6gh-python3.9-pyopencl-2022.2.1' from 'daemon'
When evaluating attribute ‘python39Packages.pyopencl’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyopencl/default.nix:45:
```
   |
45 |     description = "Python wrapper for OpenCL";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.reikna:

got build log for '/nix/store/jj86yxbwg3pacjqiczkldndglpi7dscd-python3.9-reikna-0.7.6' from 'daemon'
When evaluating attribute ‘python39Packages.reikna’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/reikna/default.nix:37:
```
   |
37 |     description = "GPGPU algorithms for PyCUDA and PyOpenCL";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

sasview:

warning: unused-argument
Unused argument: `which`.
Near pkgs/applications/science/misc/sasview/default.nix:4:3:
```
  |
4 | , which
  |   ^
```
