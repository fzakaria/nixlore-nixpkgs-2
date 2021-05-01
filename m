From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:52:20 +0000
Message-ID: <121412.c830669127@nixpkgs.nixlore.dev>
In-Reply-To: <121412@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#issuecomment-830669127
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121412` at f3e2d922 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- python38Packages.indexed-zstd
- python38Packages.indexed_bzip2
- python38Packages.indexed_gzip
- python38Packages.lzmaffi
- python39Packages.indexed-zstd
- python39Packages.indexed_bzip2
- python39Packages.indexed_gzip
- python39Packages.lzmaffi
- ratarmount

  10 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/lzmaffi/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/indexed-zstd/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/indexed_bzip2/default.nix:19:0:
```
   |
19 |     description = "Python library to seek within compressed bzip2 files";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/indexed_bzip2/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/indexed_gzip/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/archivers/ratarmount/default.nix:23:0:
```
   |
23 |     description = "Mounts archives as read-only file systems by way of indexing";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/indexed-zstd/default.nix:23:0:
```
   |
23 |     description = "Python library to seek within compressed zstd files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/lzmaffi/default.nix:21:0:
```
   |
21 |     description = "Python library to seek within compressed xz files";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/indexed_gzip/default.nix:26:0:
```
   |
26 |     description = "Python library to seek within compressed gzip files";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/archivers/ratarmount/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 121412` at f3e2d922 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- python38Packages.indexed-zstd
- python38Packages.indexed_bzip2
- python38Packages.indexed_gzip
- python38Packages.lzmaffi
- python39Packages.indexed-zstd
- python39Packages.indexed_bzip2
- python39Packages.indexed_gzip
- python39Packages.lzmaffi
- ratarmount

  10 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/indexed-zstd/default.nix:23:0:
```
   |
23 |     description = "Python library to seek within compressed zstd files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/lzmaffi/default.nix:21:0:
```
   |
21 |     description = "Python library to seek within compressed xz files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/indexed_bzip2/default.nix:19:0:
```
   |
19 |     description = "Python library to seek within compressed bzip2 files";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/indexed-zstd/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/indexed_gzip/default.nix:26:0:
```
   |
26 |     description = "Python library to seek within compressed gzip files";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/indexed_bzip2/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/archivers/ratarmount/default.nix:23:0:
```
   |
23 |     description = "Mounts archives as read-only file systems by way of indexing";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/indexed_gzip/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/archivers/ratarmount/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/lzmaffi/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
