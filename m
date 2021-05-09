From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opsdroid: init at 0.22.0 + dependencies
Date: Sun, 09 May 2021 16:25:28 +0000
Message-ID: <122364.c835838570@nixpkgs.nixlore.dev>
In-Reply-To: <122364@nixpkgs.nixlore.dev>
References: <122364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122364#issuecomment-835838570
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122364` at 7374ce00 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.udatetime <https://gist.github.com/b947d180c9199bd10add7b498ed21ce1>

  7 packages skipped due to time constraints:

- opsdroid
- python38Packages.ibm-cloud-sdk-core
- python38Packages.ibm-watson
- python38Packages.pycron
- python39Packages.ibm-cloud-sdk-core
- python39Packages.ibm-watson
- python39Packages.pycron

  19 packages built successfully:

- python38Packages.delorean
- python38Packages.get-video-properties
- python38Packages.matrix-api-async
- python38Packages.mattermostdriver
- python38Packages.mockupdb
- python38Packages.motor
- python38Packages.opsdroid_get_image_size
- python38Packages.puremagic
- python38Packages.udatetime
- python38Packages.watchgod
- python39Packages.delorean
- python39Packages.get-video-properties
- python39Packages.matrix-api-async
- python39Packages.mattermostdriver
- python39Packages.mockupdb
- python39Packages.motor
- python39Packages.opsdroid_get_image_size
- python39Packages.puremagic
- python39Packages.watchgod

  14 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/opsdroid/default.nix:31:16:
```
   |
31 |     homepage = https://opsdroid.dev/;
   |                ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/opsdroid/default.nix:30:0:
```
   |
30 |     description = "An open source chat-ops bot framework";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/delorean/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/matrix-api-async/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy3k
  |                                       ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/networking/opsdroid/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, python3Packages }:
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/opsdroid/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, python3Packages }:
  |                                 ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/watchgod/default.nix:19:0:
```
   |
19 |     description = "Simple, modern file watching and code reload in python";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/opsdroid/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/ibm-watson/default.nix:47:3:
```
   |
47 |   checkPhase = ''
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/motor/default.nix:23:0:
```
   |
23 |     description = "Non-blocking MongoDB driver for Tornado or asyncio";
   | ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/puremagic/default.nix:26:16:
```
   |
26 |     homepage = https://github.com/cdgriffith/puremagic;
   |                ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/opsdroid_get_image_size/default.nix:21:16:
```
   |
21 |     homepage = https://github.com/opsdroid/image_size;
   |                ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/pycron/default.nix:27:16:
```
   |
27 |     homepage = https://github.com/kipe/pycron;
   |                ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/udatetime/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122364` at 7374ce00 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.udatetime <https://gist.github.com/bb1a335c50a7b2fa1d4b96022d08bb53>

  7 packages skipped due to time constraints:

- opsdroid
- python38Packages.ibm-cloud-sdk-core
- python38Packages.ibm-watson
- python38Packages.pycron
- python39Packages.ibm-cloud-sdk-core
- python39Packages.ibm-watson
- python39Packages.pycron

  19 packages built successfully:

- python38Packages.delorean
- python38Packages.get-video-properties
- python38Packages.matrix-api-async
- python38Packages.mattermostdriver
- python38Packages.mockupdb
- python38Packages.motor
- python38Packages.opsdroid_get_image_size
- python38Packages.puremagic
- python38Packages.udatetime
- python38Packages.watchgod
- python39Packages.delorean
- python39Packages.get-video-properties
- python39Packages.matrix-api-async
- python39Packages.mattermostdriver
- python39Packages.mockupdb
- python39Packages.motor
- python39Packages.opsdroid_get_image_size
- python39Packages.puremagic
- python39Packages.watchgod

  14 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/matrix-api-async/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy3k
  |                                       ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/opsdroid_get_image_size/default.nix:21:16:
```
   |
21 |     homepage = https://github.com/opsdroid/image_size;
   |                ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/puremagic/default.nix:26:16:
```
   |
26 |     homepage = https://github.com/cdgriffith/puremagic;
   |                ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/opsdroid/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, python3Packages }:
  |                                 ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/motor/default.nix:23:0:
```
   |
23 |     description = "Non-blocking MongoDB driver for Tornado or asyncio";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/opsdroid/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/pycron/default.nix:27:16:
```
   |
27 |     homepage = https://github.com/kipe/pycron;
   |                ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/watchgod/default.nix:19:0:
```
   |
19 |     description = "Simple, modern file watching and code reload in python";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/networking/opsdroid/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, python3Packages }:
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/delorean/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/udatetime/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/ibm-watson/default.nix:47:3:
```
   |
47 |   checkPhase = ''
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/opsdroid/default.nix:31:16:
```
   |
31 |     homepage = https://opsdroid.dev/;
   |                ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/opsdroid/default.nix:30:0:
```
   |
30 |     description = "An open source chat-ops bot framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
