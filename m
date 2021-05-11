From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-{actdiag,nwdiag,seqdiag}: init at 2.0.0
Date: Tue, 11 May 2021 09:48:30 +0000
Message-ID: <122556.c838178443@nixpkgs.nixlore.dev>
In-Reply-To: <122556@nixpkgs.nixlore.dev>
References: <122556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122556#issuecomment-838178443
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122556` at 32121d0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.sphinxcontrib-actdiag
- python38Packages.sphinxcontrib-nwdiag
- python38Packages.sphinxcontrib-seqdiag
- python39Packages.sphinxcontrib-actdiag
- python39Packages.sphinxcontrib-nwdiag
- python39Packages.sphinxcontrib-seqdiag

  6 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix:25:0:
```
   |
25 |     description = "Sphinx seqdiag extension";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinxcontrib-actdiag/default.nix:25:0:
```
   |
25 |     description = "Sphinx actdiag extension";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/sphinxcontrib-actdiag/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix:25:0:
```
   |
25 |     description = "Sphinx nwdiag extension";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 122556` at 32121d0e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.sphinxcontrib-actdiag
- python38Packages.sphinxcontrib-nwdiag
- python38Packages.sphinxcontrib-seqdiag
- python39Packages.sphinxcontrib-actdiag
- python39Packages.sphinxcontrib-nwdiag
- python39Packages.sphinxcontrib-seqdiag

  6 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/sphinxcontrib-actdiag/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix:25:0:
```
   |
25 |     description = "Sphinx seqdiag extension";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinxcontrib-actdiag/default.nix:25:0:
```
   |
25 |     description = "Sphinx actdiag extension";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix:25:0:
```
   |
25 |     description = "Sphinx nwdiag extension";
   | ^
```
