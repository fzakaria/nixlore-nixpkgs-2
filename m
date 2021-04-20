From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyimpfuzzy: init at 0.5
Date: Tue, 20 Apr 2021 23:29:52 +0000
Message-ID: <120004.c823665545@nixpkgs.nixlore.dev>
In-Reply-To: <120004@nixpkgs.nixlore.dev>
References: <120004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120004#issuecomment-823665545
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120004` at d0034b32 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyimpfuzzy
- python39Packages.pyimpfuzzy

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyimpfuzzy/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2; # unclear about variant
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyimpfuzzy/default.nix:25:0:
```
   |
25 |     description = "A Python module which calculates and compares the impfuzzy (import fuzzy hashing)";
   | ^
```
--------

Result of `nixpkgs-review pr 120004` at d0034b32 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyimpfuzzy
- python39Packages.pyimpfuzzy

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyimpfuzzy/default.nix:25:0:
```
   |
25 |     description = "A Python module which calculates and compares the impfuzzy (import fuzzy hashing)";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyimpfuzzy/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2; # unclear about variant
   |     ^
```
