From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 07:11:34 +0000
Message-ID: <127000.c862111359@nixpkgs.nixlore.dev>
In-Reply-To: <127000@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#issuecomment-862111359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127000` at 126132f8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- python38Packages.downloader-cli
- python38Packages.itunespy
- python38Packages.pydes
- python38Packages.simber
- python38Packages.youtube_search
- python39Packages.downloader-cli
- python39Packages.itunespy
- python39Packages.pydes
- python39Packages.simber
- python39Packages.youtube_search
- ytmdl

  5 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pydes/default.nix:14:0:
```
   |
14 |     description = "A pure python module which implements the DES and Triple-DES encryption algorithms";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/simber/default.nix:16:0:
```
   |
16 |     description = "Simple, minimal and powerful logger for Python";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/itunespy/default.nix:16:0:
```
   |
16 |     description = "A simple library to fetch data from the iTunes Store API";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/downloader-cli/default.nix:16:0:
```
   |
16 |     description = "A simple downloader written in Python with an awesome customizable progressbar. ";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/youtube_search/default.nix:18:0:
```
   |
18 |     description = "Tool for searching for youtube videos to avoid using their heavily rate-limited API";
   | ^
```
--------

Result of `nixpkgs-review pr 127000` at 126132f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- python38Packages.downloader-cli
- python38Packages.itunespy
- python38Packages.pydes
- python38Packages.simber
- python38Packages.youtube_search
- python39Packages.downloader-cli
- python39Packages.itunespy
- python39Packages.pydes
- python39Packages.simber
- python39Packages.youtube_search
- ytmdl

  5 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/itunespy/default.nix:16:0:
```
   |
16 |     description = "A simple library to fetch data from the iTunes Store API";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/simber/default.nix:16:0:
```
   |
16 |     description = "Simple, minimal and powerful logger for Python";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/downloader-cli/default.nix:16:0:
```
   |
16 |     description = "A simple downloader written in Python with an awesome customizable progressbar. ";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pydes/default.nix:14:0:
```
   |
14 |     description = "A pure python module which implements the DES and Triple-DES encryption algorithms";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/youtube_search/default.nix:18:0:
```
   |
18 |     description = "Tool for searching for youtube videos to avoid using their heavily rate-limited API";
   | ^
```
