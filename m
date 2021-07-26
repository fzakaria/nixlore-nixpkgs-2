From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfakewebcam: init at 0.1.0
Date: Mon, 26 Jul 2021 23:51:08 +0000
Message-ID: <131617.c887103763@nixpkgs.nixlore.dev>
In-Reply-To: <131617@nixpkgs.nixlore.dev>
References: <131617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131617#issuecomment-887103763
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131617` at d463a1bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyfakewebcam
- python39Packages.pyfakewebcam

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyfakewebcam/default.nix:17:0:
```
   |
17 |     description = "A library for writing RGB frames to a fake webcam device on Linux";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pyfakewebcam/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, numpy, opencv4, ... }:
  |        ^
```
--------

Result of `nixpkgs-review pr 131617` at f29dc6c4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyfakewebcam
- python39Packages.pyfakewebcam
