From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.b2sdk: 1.6.0 -> 1.7.0
Date: Sat, 08 May 2021 03:08:16 +0000
Message-ID: <122138.c835030436@nixpkgs.nixlore.dev>
In-Reply-To: <122138@nixpkgs.nixlore.dev>
References: <122138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122138#issuecomment-835030436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122138` at 9c0a6126 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2 <https://gist.github.com/d51c42704c8d5460e51b33154afb3c09>

  9 packages built successfully:

- deja-dup
- duplicity
- duply
- python38Packages.arrow_0
- python38Packages.b2sdk
- python38Packages.rst2ansi
- python39Packages.arrow_0
- python39Packages.b2sdk
- python39Packages.rst2ansi

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/b2sdk/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/rst2ansi/default.nix:23:0:
```
   |
23 |     description = "A rst converter to ansi-decorated console output";
   | ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/b2sdk/default.nix:1:63:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, setuptools-scm, isPy27, pytestCheckHook
  |                                                               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/rst2ansi/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122138` at db648766 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2 <https://gist.github.com/ba263605d0bb23a455ab0c3d795e1ea8>

  9 packages built successfully:

- deja-dup
- duplicity
- duply
- python38Packages.arrow_0
- python38Packages.b2sdk
- python38Packages.rst2ansi
- python39Packages.arrow_0
- python39Packages.b2sdk
- python39Packages.rst2ansi

  3 suggestions:

- warning: unused-argument

Unused argument: `chai`.
Near pkgs/development/python-modules/arrow/0.nix:2:9:
```
  |
2 | , nose, chai, simplejson, backports_functools_lru_cache
  |         ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/rst2ansi/default.nix:24:0:
```
   |
24 |     description = "A rst converter to ansi-decorated console output";
   | ^
```
- warning: unused-argument

Unused argument: `nose`.
Near pkgs/development/python-modules/arrow/0.nix:2:3:
```
  |
2 | , nose, chai, simplejson, backports_functools_lru_cache
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
