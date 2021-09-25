From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cftime: 1.5.0 -> 1.5.1
Date: Sat, 25 Sep 2021 03:23:09 +0000
Message-ID: <139372.c927002629@nixpkgs.nixlore.dev>
In-Reply-To: <139372@nixpkgs.nixlore.dev>
References: <139372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139372#issuecomment-927002629
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139372` at 7d4a548a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.pygmt
- python39Packages.pygmt

  4 packages skipped due to time constraints:

- python38Packages.arviz
- python38Packages.pymc3
- python39Packages.arviz
- python39Packages.pymc3

  16 packages built successfully:

- python38Packages.boltztrap2
- python38Packages.cftime
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.netcdf4
- python38Packages.sfepy
- python38Packages.sunpy
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.cftime
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.netcdf4
- python39Packages.sfepy
- python39Packages.sunpy
- python39Packages.wrf-python

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cftime/default.nix:39:0:
```
   |
39 |     description = "Time-handling functionality from netcdf4-python";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/cftime/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cftime/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/cftime/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 139372` at 7d4a548a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.arviz <https://gist.github.com/c69cc5b22b3e2254ee7bacb1e5ae3f73>
- python38Packages.pymc3 <https://gist.github.com/9848d22d0d33da954179500dd1b4125f>
- python39Packages.arviz <https://gist.github.com/2b37dcc4794ae121c1bb7e890f7747a4>
- python39Packages.pymc3 <https://gist.github.com/1ec2b1b48b80b05c3e278652935a79b3>

  20 packages built successfully:

- python38Packages.boltztrap2
- python38Packages.cftime
- python38Packages.datashader
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.netcdf4
- python38Packages.pygmt
- python38Packages.sfepy
- python38Packages.sunpy
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.cftime
- python39Packages.datashader
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.netcdf4
- python39Packages.pygmt
- python39Packages.sfepy
- python39Packages.sunpy
- python39Packages.wrf-python

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cftime/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cftime/default.nix:39:0:
```
   |
39 |     description = "Time-handling functionality from netcdf4-python";
   | ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/cftime/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/cftime/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
