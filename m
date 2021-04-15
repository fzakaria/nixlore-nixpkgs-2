From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:35:41 +0000
Message-ID: <119573.c820746067@nixpkgs.nixlore.dev>
In-Reply-To: <119573@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#issuecomment-820746067
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119573` at 7f7b3c7a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.py3nvml
- python38Packages.pySMART_smartx
- python38Packages.pymdstat
- python38Packages.sparklines
- python39Packages.py3nvml
- python39Packages.pySMART_smartx
- python39Packages.pymdstat
- python39Packages.sparklines

  7 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pymdstat/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sparklines/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pySMART_smartx/default.nix:16:0:
```
   |
16 |     description = "It's a fork of pySMART with lots of bug fix and enhances";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/py3nvml/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pySMART_smartx/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/py3nvml/default.nix:19:0:
```
   |
19 |     description = "Python 3 compatible bindings to the NVIDIA Management Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymdstat/default.nix:16:0:
```
   |
16 |     description = "A pythonic library to parse Linux /proc/mdstat file";
   | ^
```
--------

Result of `nixpkgs-review pr 119573` at 7f7b3c7a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.py3nvml
- python38Packages.pySMART_smartx
- python38Packages.pymdstat
- python38Packages.sparklines
- python39Packages.py3nvml
- python39Packages.pySMART_smartx
- python39Packages.pymdstat
- python39Packages.sparklines

  7 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/py3nvml/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pySMART_smartx/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/py3nvml/default.nix:19:0:
```
   |
19 |     description = "Python 3 compatible bindings to the NVIDIA Management Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymdstat/default.nix:16:0:
```
   |
16 |     description = "A pythonic library to parse Linux /proc/mdstat file";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sparklines/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pymdstat/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pySMART_smartx/default.nix:16:0:
```
   |
16 |     description = "It's a fork of pySMART with lots of bug fix and enhances";
   | ^
```
