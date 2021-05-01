From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 16:41:56 +0000
Message-ID: <121402.c830659529@nixpkgs.nixlore.dev>
In-Reply-To: <121402@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#issuecomment-830659529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121402` at cb6c7daa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil

  11 packages built successfully:

- clight
- clightd
- ddcui
- ddcutil
- enlightenment.enlightenment
- i2c-tools
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- liquidctl (python38Packages.liquidctl)
- python38Packages.i2c-tools
- python39Packages.i2c-tools
- python39Packages.liquidctl

  6 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/liquidctl/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/liquidctl/default.nix:56:5:
```
   |
56 |     license     = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/i2c-tools/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/os-specific/linux/i2c-tools/python.nix:17:0:
```
   |
17 |     description = "wrapper for i2c-tools' smbus stuff";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/liquidctl/default.nix:53:0:
```
   |
53 |     description = "Cross-platform CLI and Python drivers for AIO liquid coolers and other devices";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/i2c-tools/python.nix:19:5:
```
   |
19 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 121402` at cb6c7daa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil

  11 packages built successfully:

- clight
- clightd
- ddcui
- ddcutil
- enlightenment.enlightenment
- i2c-tools
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- liquidctl (python38Packages.liquidctl)
- python38Packages.i2c-tools
- python39Packages.i2c-tools
- python39Packages.liquidctl

  5 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/liquidctl/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/liquidctl/default.nix:56:5:
```
   |
56 |     license     = licenses.gpl3;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/os-specific/linux/i2c-tools/python.nix:17:0:
```
   |
17 |     description = "wrapper for i2c-tools' smbus stuff";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/i2c-tools/python.nix:19:5:
```
   |
19 |     license = licenses.gpl2;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/liquidctl/default.nix:53:0:
```
   |
53 |     description = "Cross-platform CLI and Python drivers for AIO liquid coolers and other devices";
   | ^
```
