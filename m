From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-protobuf: Add missing inputs
Date: Fri, 17 Sep 2021 11:32:04 +0000
Message-ID: <138198.c921725110@nixpkgs.nixlore.dev>
In-Reply-To: <138198@nixpkgs.nixlore.dev>
References: <138198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138198#issuecomment-921725110
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138198` at 8ae61d08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- or-tools

  8 packages built successfully:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python38Packages.types-futures
- python38Packages.types-protobuf
- python39Packages.mypy-protobuf
- python39Packages.ortools
- python39Packages.types-futures
- python39Packages.types-protobuf

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/mypy-protobuf/default.nix:17:0:
```
   |
17 |     description = "Generate mypy stub files from protobuf specs";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/types-futures/default.nix:13:0:
```
   |
13 |     description = "Typing stubs for futures";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/types-protobuf/default.nix:15:0:
```
   |
15 |     description = "Typing stubs for protobuf";
   | ^
```
--------

Result of `nixpkgs-review pr 138198` at 8ae61d08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- or-tools

  8 packages built successfully:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python38Packages.types-futures
- python38Packages.types-protobuf
- python39Packages.mypy-protobuf
- python39Packages.ortools
- python39Packages.types-futures
- python39Packages.types-protobuf

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/types-futures/default.nix:13:0:
```
   |
13 |     description = "Typing stubs for futures";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/mypy-protobuf/default.nix:17:0:
```
   |
17 |     description = "Generate mypy stub files from protobuf specs";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/types-protobuf/default.nix:15:0:
```
   |
15 |     description = "Typing stubs for protobuf";
   | ^
```
