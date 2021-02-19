From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.3 -> 0.9.4
Date: Fri, 19 Feb 2021 09:36:31 +0000
Message-ID: <113670.c781957277@nixpkgs.nixlore.dev>
In-Reply-To: <113670@nixpkgs.nixlore.dev>
References: <113670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113670#issuecomment-781957277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113670` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis

  1 package failed to build and already failed to build on hydra master:

- python39Packages.qiskit-ibmq-provider: plain log <https://termbin.com/xpwu>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/114bf36857790bb692a854b7009ecd24/raw/index.html>

41 packages built:

- maturin
- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.johnnycanencrypt
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-ignis
- python37Packages.qiskit-terra
- python37Packages.retworkx
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.tumpa
- python37Packages.wasmer
- python38Packages.fastapi
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.johnnycanencrypt
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.retworkx
- python38Packages.snapshottest
- python38Packages.starlette
- python38Packages.tumpa
- python38Packages.wasmer
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.johnnycanencrypt
- python39Packages.qiskit-terra
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.starlette
- python39Packages.tumpa
- python39Packages.wasmer
- qutebrowser

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.graphene:

Unused argument: `iso8601`.
Near pkgs/development/python-modules/graphene/default.nix:5:3:
```
  |
5 | , iso8601
  |   ^
```
python37Packages.johnnycanencrypt:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/rust/default.nix:259:3:
```
    |
259 |   installPhase = args.installPhase or ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python37Packages.qiskit-aer:

Unused argument: `conan`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:9:3:
```
  |
9 | , conan
  |   ^
```
python37Packages.tumpa:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.graphene:

Unused argument: `iso8601`.
Near pkgs/development/python-modules/graphene/default.nix:5:3:
```
  |
5 | , iso8601
  |   ^
```
python38Packages.johnnycanencrypt:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/rust/default.nix:259:3:
```
    |
259 |   installPhase = args.installPhase or ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python38Packages.qiskit-aer:

Unused argument: `conan`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:9:3:
```
  |
9 | , conan
  |   ^
```
python38Packages.tumpa:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.graphene:

Unused argument: `iso8601`.
Near pkgs/development/python-modules/graphene/default.nix:5:3:
```
  |
5 | , iso8601
  |   ^
```
python39Packages.johnnycanencrypt:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/rust/default.nix:259:3:
```
    |
259 |   installPhase = args.installPhase or ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python39Packages.tumpa:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
