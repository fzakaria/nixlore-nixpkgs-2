From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] skytemple: init at 1.2.3
Date: Sun, 30 May 2021 17:52:40 +0000
Message-ID: <124977.c851036855@nixpkgs.nixlore.dev>
In-Reply-To: <124977@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977#issuecomment-851036855
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124977` at b84ea4d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built successfully:

- python38Packages.explorerscript
- python38Packages.ndspy
- python38Packages.py-desmume
- python38Packages.pygtkspellcheck
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-icons
- python38Packages.skytemple-rust
- python38Packages.skytemple-ssb-debugger
- python38Packages.tilequant
- python39Packages.explorerscript
- python39Packages.ndspy
- python39Packages.py-desmume
- python39Packages.pygtkspellcheck
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-icons
- python39Packages.skytemple-rust
- python39Packages.skytemple-ssb-debugger
- python39Packages.tilequant
- skytemple

  11 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/skytemple-files/default.nix:19:0:
```
   |
19 |     description = "Python library to edit the ROM of Pokémon Mystery Dungeon Explorers of Sky";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/skytemple-dtef/default.nix:18:0:
```
   |
18 |     description = "A format for standardized rule-based tilesets with 256 adjacency combinations";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pygtkspellcheck/default.nix:16:0:
```
   |
16 |     description = "A Python spell-checking library for GtkTextViews based on Enchant";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pygtkspellcheck/default.nix:17:5:
```
   |
17 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ndspy/default.nix:17:5:
```
   |
17 |     license = licenses.gpl3;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/skytemple-icons/default.nix:16:0:
```
   |
16 |     description = "Icons for SkyTemple";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/skytemple-rust/default.nix:24:0:
```
   |
24 |     description = "Binary Rust extensions for SkyTemple";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/tilequant/default.nix:30:0:
```
   |
30 |     description = "Tool for quantizing image colors using tile-based palette restrictions";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/py-desmume/default.nix:36:0:
```
   |
36 |     description = "Python library to interface with DeSmuME, the Nintendo DS emulator";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ndspy/default.nix:16:0:
```
   |
16 |     description = "A Python library for many Nintendo DS file formats";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/skytemple-ssb-debugger/default.nix:32:0:
```
   |
32 |     description = "Script Engine Debugger for Pokémon Mystery Dungeon Explorers of Sky";
   | ^
```
