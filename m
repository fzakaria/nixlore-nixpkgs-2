From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mpmath: fix CVE-2021-29063
Date: Sat, 29 Oct 2022 16:45:01 +0000
Message-ID: <198332.c1295897452@nixpkgs.nixlore.dev>
In-Reply-To: <198332@nixpkgs.nixlore.dev>
References: <198332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198332#issuecomment-1295897452
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198332` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python310Packages.accupy
- python310Packages.pymatgen-lammps
- python39Packages.accupy
- python39Packages.pymatgen-lammps

  28 packages failed to build and already failed to build on hydra master:

- python310Packages.atomman: plain log <https://termbin.com/h2tt>
- python310Packages.devito: plain log <https://termbin.com/fwt8>
- python310Packages.distrax: plain log <https://termbin.com/t718>
- python310Packages.qiskit: log was empty
- python310Packages.qiskit-aer: log was empty
- python310Packages.qiskit-finance: log was empty
- python310Packages.qiskit-ibmq-provider: log was empty
- python310Packages.qiskit-ignis: log was empty
- python310Packages.qiskit-machine-learning: log was empty
- python310Packages.qiskit-nature: log was empty
- python310Packages.qiskit-optimization: log was empty
- python310Packages.qiskit-terra: plain log <https://termbin.com/ek5u>
- python310Packages.rlax: log was empty
- python310Packages.sfepy: plain log <https://termbin.com/u7uy>
- python39Packages.atomman: plain log <https://termbin.com/ozzu>
- python39Packages.devito: plain log <https://termbin.com/apka>
- python39Packages.distrax: plain log <https://termbin.com/9kkg>
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-aer: log was empty
- python39Packages.qiskit-finance: log was empty
- python39Packages.qiskit-ibmq-provider: log was empty
- python39Packages.qiskit-ignis: log was empty
- python39Packages.qiskit-machine-learning: log was empty
- python39Packages.qiskit-nature: log was empty
- python39Packages.qiskit-optimization: log was empty
- python39Packages.qiskit-terra: plain log <https://termbin.com/ykks>
- python39Packages.rlax: log was empty
- python39Packages.sfepy: plain log <https://termbin.com/uzr0>

  2 packages failed to build and are new build failures:

- python39Packages.ffcv: log was empty
- python39Packages.pytorch-pfn-extras: plain log <https://termbin.com/47n3>

81 packages built:

- cvehound
- jelly
- myfitnesspal (python310Packages.myfitnesspal)
- octavePackages.symbolic
- python310Packages.angr
- python310Packages.angrcli
- python310Packages.angrop
- python310Packages.atsim_potentials
- python310Packages.bitcoin-utils-fork-minimal
- python310Packages.block-io
- python310Packages.cairo-lang
- python310Packages.castepxbin
- python310Packages.cirq
- python310Packages.cirq-aqt
- python310Packages.cirq-core
- python310Packages.cirq-google
- python310Packages.cirq-ionq
- python310Packages.cirq-pasqal
- python310Packages.cirq-rigetti
- python310Packages.cirq-web
- python310Packages.diofant
- python310Packages.fenics
- python310Packages.ffcv
- python310Packages.ipydatawidgets
- python310Packages.measurement
- python310Packages.mpmath
- python310Packages.nbval
- python310Packages.nipy
- python310Packages.onnx
- python310Packages.onnxconverter-common
- python310Packages.paranoid-crypto
- python310Packages.pydy
- python310Packages.pymatgen
- python310Packages.pytorch-pfn-extras
- python310Packages.skl2onnx
- python310Packages.stim
- python310Packages.sumo
- python310Packages.symengine
- python310Packages.sympy
- python310Packages.tensorflow-probability
- python310Packages.transforms3d
- python310Packages.trfl
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.atsim_potentials
- python39Packages.bitcoin-utils-fork-minimal
- python39Packages.block-io
- python39Packages.cairo-lang
- python39Packages.castepxbin
- python39Packages.cirq
- python39Packages.cirq-aqt
- python39Packages.cirq-core
- python39Packages.cirq-google
- python39Packages.cirq-ionq
- python39Packages.cirq-pasqal
- python39Packages.cirq-rigetti
- python39Packages.cirq-web
- python39Packages.diofant
- python39Packages.fenics
- python39Packages.ipydatawidgets
- python39Packages.measurement
- python39Packages.mpmath
- python39Packages.myfitnesspal
- python39Packages.nbval
- python39Packages.nipy
- python39Packages.onnx
- python39Packages.onnxconverter-common
- python39Packages.paranoid-crypto
- python39Packages.pydy
- python39Packages.pymatgen
- python39Packages.skl2onnx
- python39Packages.stim
- python39Packages.sumo
- python39Packages.symengine
- python39Packages.sympy
- python39Packages.tensorflow-probability
- python39Packages.transforms3d
- python39Packages.trfl
- sage
- sageWithDoc

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

octavePackages.symbolic:

got build log for '/nix/store/wnw7aq8zr1p5jffvj1rbj7npzas0sl1a-octave-7.1.0-symbolic-3.0.1' from 'daemon'
When evaluating attribute ‘octavePackages.symbolic’:
warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/interpreters/octave/build-octave-package.nix:88:10:
```
   |
88 |   inherit dontPatch patches patchPhase;
   |          ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

python310Packages.atomman:

error: build log of '/nix/store/fhrkbsnv9f6ln5jjddg5drlqj5i9189y-python3.10-atomman-1.4.6' is not available
When evaluating attribute ‘python310Packages.atomman’:
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/atomman/default.nix:17:3:
```
   |
17 | , pythonAtLeast
   |   ^
```
python310Packages.bitcoin-utils-fork-minimal:

got build log for '/nix/store/zkqr56w4kf5xkmjp7sd1yn94qfv2lh2x-python3.10-bitcoin-utils-fork-minimal-0.4.11.6' from 'daemon'
When evaluating attribute ‘python310Packages.bitcoin-utils-fork-minimal’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sympy==1.3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ecdsa==0.17.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.block-io:

got build log for '/nix/store/wyxibpyx0bbv6h51l8w7lgh821pgck9p-python3.10-block-io-2.0.6' from 'daemon'
When evaluating attribute ‘python310Packages.block-io’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/block-io/default.nix:46:
```
   |
46 |     description = "Integrate Bitcoin, Dogecoin and Litecoin in your Python applications using block.io";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.cairo-lang:

got build log for '/nix/store/z3y3i026anvm9v2a3d4wzdzww35a88y3-python3.10-cairo-lang-0.10.0' from 'daemon'
When evaluating attribute ‘python310Packages.cairo-lang’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python310Packages.cirq-aqt:

got build log for '/nix/store/b6gh1dsnv201ib4ndp61zq2lggxxw1vz-python3.10-cirq-aqt-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-aqt’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq-core:

got build log for '/nix/store/4h7ywkxjfp94xmm83zh9mvvxn9r3kr15-python3.10-cirq-core-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-core’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq-google:

got build log for '/nix/store/qjyw0lljnkzy2993j5bf3mvcqgfcqwya-python3.10-cirq-google-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-google’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq-ionq:

got build log for '/nix/store/vakpqksr3y523d9hkryjkby0si7gmj2j-python3.10-cirq-ionq-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-ionq’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq:

got build log for '/nix/store/3z9z92hqsf0pjab0z13cs0cbsfzgabxr-python3.10-cirq-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq-pasqal:

got build log for '/nix/store/sxgcxy8j45zxaqxfsisp5wcfjry8hr3j-python3.10-cirq-pasqal-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-pasqal’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq-rigetti:

got build log for '/nix/store/p4pwj7lahxws17l8pvvzav6h2mqhqjg5-python3.10-cirq-rigetti-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-rigetti’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'attrs~=20.3.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'certifi~=2021.5.30' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'h11~=0.9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpcore~=0.11.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx~=0.15.5' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna~=2.10' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyjwt~=1.7.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'qcs-api-client~=0.8.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'iso8601~=0.1.14' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'rfc3986~=1.5.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyquil~=3.0.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pydantic~=1.8.2' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.cirq-web:

got build log for '/nix/store/m1k1rzhlq2hymcmzfgcfb04zfl0imf8p-python3.10-cirq-web-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-web’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.fenics:

got build log for '/nix/store/3c102yrzzhmz1718ryzapmf65laf9yzj-python3.10-dolfin-2019.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.fenics’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/fenics/default.nix:258:
```
    |
258 |       description = "Python bindings for the DOLFIN FEM compiler";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fenics/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/fenics/default.nix:261:7:
```
    |
261 |       license = lib.licenses.lgpl3;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `gtest`.
Near pkgs/development/python-modules/fenics/default.nix:9:3:
```
  |
9 | , gtest
  |   ^
```
python310Packages.qiskit-aer:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `setuptools`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:28:3:
```
   |
28 | , setuptools
   |   ^
```
python310Packages.qiskit-machine-learning:

warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:3:3:
```
  |
3 | , pythonAtLeast
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.atomman:

error: build log of '/nix/store/b59r2sxpg8pnvl64hv2s8bws9q82d4k0-python3.9-atomman-1.4.6' is not available
When evaluating attribute ‘python39Packages.atomman’:
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/atomman/default.nix:17:3:
```
   |
17 | , pythonAtLeast
   |   ^
```
python39Packages.bitcoin-utils-fork-minimal:

got build log for '/nix/store/i5hfiy84cs14aw3cpsg20ngw9l2fpg39-python3.9-bitcoin-utils-fork-minimal-0.4.11.6' from 'daemon'
When evaluating attribute ‘python39Packages.bitcoin-utils-fork-minimal’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sympy==1.3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ecdsa==0.17.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.block-io:

got build log for '/nix/store/dixfkzc1n73rrd47x9iwfgj0h0q3wibc-python3.9-block-io-2.0.6' from 'daemon'
When evaluating attribute ‘python39Packages.block-io’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/block-io/default.nix:46:
```
   |
46 |     description = "Integrate Bitcoin, Dogecoin and Litecoin in your Python applications using block.io";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.cairo-lang:

got build log for '/nix/store/iadmq61c1qal3cwhjca5i9ifcki1pvps-python3.9-cairo-lang-0.10.0' from 'daemon'
When evaluating attribute ‘python39Packages.cairo-lang’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python39Packages.cirq-aqt:

got build log for '/nix/store/x0avk0qclx6xf4nps2mp02pfgh1ambdy-python3.9-cirq-aqt-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-aqt’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-core:

got build log for '/nix/store/kirx9q8z6k3xjg2dlkdx1i9g13lj09hk-python3.9-cirq-core-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-core’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-google:

got build log for '/nix/store/ingvs24vg1rk9mllb93vvw53v757hxn2-python3.9-cirq-google-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-google’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-ionq:

got build log for '/nix/store/b824bjqmknzn51z4qbd6y52q2ww7qz92-python3.9-cirq-ionq-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-ionq’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq:

got build log for '/nix/store/wwxwnh9anr8ck8rycnpnhcdv83wf9gpw-python3.9-cirq-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-pasqal:

got build log for '/nix/store/sb21dnwx4w0jsjwxsz0q6afh1jzcdjxi-python3.9-cirq-pasqal-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-pasqal’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-rigetti:

got build log for '/nix/store/imaq5gcfvbmy4i965rjwm1rykn1daj9c-python3.9-cirq-rigetti-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-rigetti’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'attrs~=20.3.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'certifi~=2021.5.30' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'h11~=0.9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpcore~=0.11.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx~=0.15.5' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna~=2.10' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyjwt~=1.7.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'qcs-api-client~=0.8.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'iso8601~=0.1.14' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'rfc3986~=1.5.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyquil~=3.0.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pydantic~=1.8.2' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-web:

got build log for '/nix/store/am2f7fmxsn0scm1xs9fy1pqvylysrf3n-python3.9-cirq-web-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-web’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.fenics:

got build log for '/nix/store/ibxlb7lkp2h47bb3z5a8zwfqx8fck3v2-python3.9-dolfin-2019.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.fenics’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/fenics/default.nix:258:
```
    |
258 |       description = "Python bindings for the DOLFIN FEM compiler";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fenics/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/fenics/default.nix:261:7:
```
    |
261 |       license = lib.licenses.lgpl3;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `gtest`.
Near pkgs/development/python-modules/fenics/default.nix:9:3:
```
  |
9 | , gtest
  |   ^
```
python39Packages.qiskit-aer:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `setuptools`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:28:3:
```
   |
28 | , setuptools
   |   ^
```
python39Packages.qiskit-machine-learning:

warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:3:3:
```
  |
3 | , pythonAtLeast
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
