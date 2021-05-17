From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyfirmata: init at 1.1.0
Date: Mon, 17 May 2021 18:13:10 +0000
Message-ID: <123386.c842530360@nixpkgs.nixlore.dev>
In-Reply-To: <123386@nixpkgs.nixlore.dev>
References: <123386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123386#issuecomment-842530360
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123386` at b3f8d92a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyfirmata
- python39Packages.pyfirmata

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyfirmata/default.nix:17:0:
```
   |
17 |     description = "A Python interface for the Firmata protocol";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pyfirmata/default.nix:1:8:
```
  |
1 | { lib, stdenv, pyserial, buildPythonPackage, fetchPypi  }:
  |        ^
```
--------

Result of `nixpkgs-review pr 123386` at 4c44ef65 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pyfirmata
- python39Packages.pyfirmata
- tests.trivial

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyfirmata/default.nix:17:0:
```
   |
17 |     description = "A Python interface for the Firmata protocol";
   | ^
```
