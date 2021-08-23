From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.zeroc-ice: 3.7.5 -> 3.7.6
Date: Mon, 23 Aug 2021 18:25:58 +0000
Message-ID: <135405.c904008513@nixpkgs.nixlore.dev>
In-Reply-To: <135405@nixpkgs.nixlore.dev>
References: <135405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135405#issuecomment-904008513
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135405` at ee1d9e12 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.zeroc-ice
- python39Packages.zeroc-ice

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/zeroc-ice/default.nix:17:0:
```
   |
17 |     description = "Comprehensive RPC framework with support for Python, C++, .NET, Java, JavaScript and more.";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/zeroc-ice/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 135405` at ee1d9e12 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.zeroc-ice
- python39Packages.zeroc-ice

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/zeroc-ice/default.nix:17:0:
```
   |
17 |     description = "Comprehensive RPC framework with support for Python, C++, .NET, Java, JavaScript and more.";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/zeroc-ice/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
