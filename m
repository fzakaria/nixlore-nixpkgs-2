From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avell-unofficial-control-center: init at 1.0.4
Date: Mon, 24 May 2021 09:29:36 +0000
Message-ID: <124234.c846913928@nixpkgs.nixlore.dev>
In-Reply-To: <124234@nixpkgs.nixlore.dev>
References: <124234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124234#issuecomment-846913928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124234` at cb4c5a59 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- avell-unofficial-control-center
- python38Packages.elevate
- python39Packages.elevate

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/misc/avell-unofficial-control-center/default.nix:18:0:
```
   |
18 |     description = "Software for controlling the keyboard backlight on some gaming laptops";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/elevate/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchPypi, buildPythonPackage, fetchpatch, setuptools_scm }:
  |        ^
```
--------

Result of `nixpkgs-review pr 124234` at 0428f437 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- avell-unofficial-control-center
- python38Packages.elevate
- python39Packages.elevate
