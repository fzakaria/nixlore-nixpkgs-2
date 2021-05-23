From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Sun, 23 May 2021 11:09:39 +0000
Message-ID: <124130.c846545140@nixpkgs.nixlore.dev>
In-Reply-To: <124130@nixpkgs.nixlore.dev>
References: <124130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124130#issuecomment-846545140
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124130` at 1de0b0e5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.cocotb
- python38Packages.cocotb-bus
- python39Packages.cocotb
- python39Packages.cocotb-bus

  15 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.icarus'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ghdl'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.modelsim'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/cocotb-bus/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.vcs'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.questa'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.sim'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cocotb-bus/default.nix:30:0:
```
   |
30 |     description = "Pre-packaged testbenching tools and reusable bus interfaces for cocotb";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.xcelium'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.activehdl'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ius'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.cvc'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.deprecations'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.riviera'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
--------

Result of `nixpkgs-review pr 124130` at 1de0b0e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.cocotb
- python38Packages.cocotb-bus
- python39Packages.cocotb
- python39Packages.cocotb-bus

  15 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.questa'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/cocotb-bus/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.sim'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ghdl'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.activehdl'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.vcs'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.icarus'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.riviera'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.cvc'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ius'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.modelsim'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cocotb-bus/default.nix:30:0:
```
   |
30 |     description = "Pre-packaged testbenching tools and reusable bus interfaces for cocotb";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.xcelium'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.deprecations'
Near pkgs/development/python-modules/cocotb/default.nix:53:0:
```
   |
53 |     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
   | ^
```
