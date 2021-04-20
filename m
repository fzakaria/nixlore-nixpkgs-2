From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Tue, 20 Apr 2021 23:54:19 +0000
Message-ID: <120009.c823674793@nixpkgs.nixlore.dev>
In-Reply-To: <120009@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#issuecomment-823674793
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120009` at 09a3b441 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- python38Packages.commoncode <https://gist.github.com/350bbc60303a95164a34adeb97069eef>
- python38Packages.extractcode <https://gist.github.com/0bd99c5a8901723275a097a3ca6e60ad>
- python38Packages.intbitset <https://gist.github.com/5bc4231d5e78dfc792a44de71a5948a6>
- python38Packages.plugincode <https://gist.github.com/a9834fc976fa646aee065cf2c84cc436>
- python38Packages.scancode-toolkit <https://gist.github.com/084970d791152f51b2cade421a62c011>
- python38Packages.typecode <https://gist.github.com/6bd180918eeb6f1c1104464d263b034c>
- python39Packages.commoncode <https://gist.github.com/e0cbe59d74f1cfa7e7f58a0a0b1363be>
- python39Packages.extractcode <https://gist.github.com/f91ec3a6a98ff122c0d42ef57496f26d>
- python39Packages.intbitset <https://gist.github.com/5fb7bbc5dc3753b82a5d68e66569df82>
- python39Packages.plugincode <https://gist.github.com/5c3b6d5eb3aec4e362c62b356959d788>
- python39Packages.scancode-toolkit <https://gist.github.com/4058d0b46f6723d4ead94ac149fc7180>
- python39Packages.spdx-tools <https://gist.github.com/9aa65d71ab635e2bbb3052adb9c708c4>
- python39Packages.typecode <https://gist.github.com/04e1e8188b8fe87583160e8a85f9898f>

  23 packages built successfully:

- python38Packages.banal
- python38Packages.debian-inspector
- python38Packages.extractcode-7z
- python38Packages.extractcode-libarchive
- python38Packages.fingerprints
- python38Packages.gemfileparser
- python38Packages.normality
- python38Packages.pymaven-patch
- python38Packages.saneyaml
- python38Packages.spdx-tools
- python38Packages.typecode-libmagic
- python38Packages.urlpy
- python39Packages.banal
- python39Packages.debian-inspector
- python39Packages.extractcode-7z
- python39Packages.extractcode-libarchive
- python39Packages.fingerprints
- python39Packages.gemfileparser
- python39Packages.normality
- python39Packages.pymaven-patch
- python39Packages.saneyaml
- python39Packages.typecode-libmagic
- python39Packages.urlpy

  11 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/extractcode/7z.nix:31:0:
```
   |
31 |     description = "A ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.019s’
Near pkgs/development/python-modules/fingerprints/default.nix:29:0:
```
   |
29 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/normality/default.nix:27:0:
```
   |
27 |     description = "Micro-library to normalize text strings";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/debian-inspector/default.nix:26:0:
```
   |
26 |     description = "Utilities to parse Debian package, copyright and control files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/typecode/libmagic.nix:32:0:
```
   |
32 |     description = "A ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/extractcode/libarchive.nix:37:0:
```
   |
37 |     description = "A ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/banal/default.nix:15:0:
```
   |
15 |     description = "Commons of banal micro-functions for Python";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/urlpy/default.nix:20:0:
```
   |
20 |     description = "Simple URL parsing, canonicalization and equivalence";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/extractcode/7z.nix:33:5:
```
   |
33 |     license = with licenses; [ asl20 lgpl21 ];
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/gemfileparser/default.nix:15:0:
```
   |
15 |     description = "A library to parse Ruby Gemfile, .gemspec and Cocoapod .podspec file using Python";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/saneyaml/default.nix:26:0:
```
   |
26 |     description = "A PyYaml wrapper with sane behaviour to read and write readable YAML safely";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120009` at 09a3b441 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python39Packages.scancode-toolkit <https://gist.github.com/f0a1cea52c7c3446927d3f3c65d06634>
- python39Packages.spdx-tools <https://gist.github.com/d89b0a237963a2472057dcf1f62f19fd>

  34 packages built successfully:

- python38Packages.banal
- python38Packages.commoncode
- python38Packages.debian-inspector
- python38Packages.extractcode
- python38Packages.extractcode-7z
- python38Packages.extractcode-libarchive
- python38Packages.fingerprints
- python38Packages.gemfileparser
- python38Packages.intbitset
- python38Packages.normality
- python38Packages.plugincode
- python38Packages.pymaven-patch
- python38Packages.saneyaml
- python38Packages.scancode-toolkit
- python38Packages.spdx-tools
- python38Packages.typecode
- python38Packages.typecode-libmagic
- python38Packages.urlpy
- python39Packages.banal
- python39Packages.commoncode
- python39Packages.debian-inspector
- python39Packages.extractcode
- python39Packages.extractcode-7z
- python39Packages.extractcode-libarchive
- python39Packages.fingerprints
- python39Packages.gemfileparser
- python39Packages.intbitset
- python39Packages.normality
- python39Packages.plugincode
- python39Packages.pymaven-patch
- python39Packages.saneyaml
- python39Packages.typecode
- python39Packages.typecode-libmagic
- python39Packages.urlpy

  16 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/debian-inspector/default.nix:26:0:
```
   |
26 |     description = "Utilities to parse Debian package, copyright and control files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/urlpy/default.nix:20:0:
```
   |
20 |     description = "Simple URL parsing, canonicalization and equivalence";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/banal/default.nix:15:0:
```
   |
15 |     description = "Commons of banal micro-functions for Python";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/typecode/libmagic.nix:32:0:
```
   |
32 |     description = "A ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/extractcode/7z.nix:33:5:
```
   |
33 |     license = with licenses; [ asl20 lgpl21 ];
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/gemfileparser/default.nix:15:0:
```
   |
15 |     description = "A library to parse Ruby Gemfile, .gemspec and Cocoapod .podspec file using Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/normality/default.nix:27:0:
```
   |
27 |     description = "Micro-library to normalize text strings";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/typecode/default.nix:34:0:
```
   |
34 |     description = "Comprehensive filetype and mimetype detection using libmagic and Pygments";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/plugincode/default.nix:30:0:
```
   |
30 |     description = "A library that provides plugin functionality for ScanCode toolkit";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.028s’
Near pkgs/development/python-modules/fingerprints/default.nix:29:0:
```
   |
29 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/extractcode/7z.nix:31:0:
```
   |
31 |     description = "A ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/saneyaml/default.nix:26:0:
```
   |
26 |     description = "A PyYaml wrapper with sane behaviour to read and write readable YAML safely";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/commoncode/default.nix:38:0:
```
   |
38 |     description = "A set of common utilities, originally split from ScanCode";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.026s’
Near pkgs/development/python-modules/fingerprints/default.nix:29:0:
```
   |
29 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/extractcode/libarchive.nix:37:0:
```
   |
37 |     description = "A ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/extractcode/default.nix:28:0:
```
   |
28 |     description = "A mostly universal archive extractor using z7zip, libarchve, other libraries and the Python standard library for reliable archive extraction";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120009` at ea558328 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit <https://gist.github.com/7c8e6e188ae97bbd301141be878e7eb8>
- python39Packages.scancode-toolkit <https://gist.github.com/21027361c248a220851e2fa08706d0bc>

  38 packages built successfully:

- python38Packages.banal
- python38Packages.commoncode
- python38Packages.debian-inspector
- python38Packages.dparse
- python38Packages.extractcode
- python38Packages.extractcode-7z
- python38Packages.extractcode-libarchive
- python38Packages.fingerprints
- python38Packages.gemfileparser
- python38Packages.intbitset
- python38Packages.normality
- python38Packages.plugincode
- python38Packages.pymaven-patch
- safety-cli (python38Packages.safety)
- python38Packages.saneyaml
- python38Packages.spdx-tools
- python38Packages.typecode
- python38Packages.typecode-libmagic
- python38Packages.urlpy
- python39Packages.banal
- python39Packages.commoncode
- python39Packages.debian-inspector
- python39Packages.dparse
- python39Packages.extractcode
- python39Packages.extractcode-7z
- python39Packages.extractcode-libarchive
- python39Packages.fingerprints
- python39Packages.gemfileparser
- python39Packages.intbitset
- python39Packages.normality
- python39Packages.plugincode
- python39Packages.pymaven-patch
- python39Packages.safety
- python39Packages.saneyaml
- python39Packages.spdx-tools
- python39Packages.typecode
- python39Packages.typecode-libmagic
- python39Packages.urlpy

  5 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/typecode/libmagic.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/extractcode/libarchive.nix:13:3:
```
   |
13 | , pytestCheckHook
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.031s’
Near pkgs/development/python-modules/fingerprints/default.nix:37:0:
```
   |
37 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.033s’
Near pkgs/development/python-modules/fingerprints/default.nix:37:0:
```
   |
37 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/extractcode/7z.nix:44:5:
```
   |
44 |     license = with licenses; [ asl20 lgpl21 ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120009` at 6f993e72 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit <https://gist.github.com/7149338073ee98d84204c9d2b3a1dccc>
- python39Packages.scancode-toolkit <https://gist.github.com/5a9e13328ebf4ca74990c04e2919e326>

  38 packages built successfully:

- python38Packages.banal
- python38Packages.commoncode
- python38Packages.debian-inspector
- python38Packages.dparse
- python38Packages.extractcode
- python38Packages.extractcode-7z
- python38Packages.extractcode-libarchive
- python38Packages.fingerprints
- python38Packages.gemfileparser
- python38Packages.intbitset
- python38Packages.normality
- python38Packages.plugincode
- python38Packages.pymaven-patch
- safety-cli (python38Packages.safety)
- python38Packages.saneyaml
- python38Packages.spdx-tools
- python38Packages.typecode
- python38Packages.typecode-libmagic
- python38Packages.urlpy
- python39Packages.banal
- python39Packages.commoncode
- python39Packages.debian-inspector
- python39Packages.dparse
- python39Packages.extractcode
- python39Packages.extractcode-7z
- python39Packages.extractcode-libarchive
- python39Packages.fingerprints
- python39Packages.gemfileparser
- python39Packages.intbitset
- python39Packages.normality
- python39Packages.plugincode
- python39Packages.pymaven-patch
- python39Packages.safety
- python39Packages.saneyaml
- python39Packages.spdx-tools
- python39Packages.typecode
- python39Packages.typecode-libmagic
- python39Packages.urlpy

  5 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.031s’
Near pkgs/development/python-modules/fingerprints/default.nix:37:0:
```
   |
37 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/typecode/libmagic.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/extractcode/7z.nix:44:5:
```
   |
44 |     license = with licenses; [ asl20 lgpl21 ];
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.030s’
Near pkgs/development/python-modules/fingerprints/default.nix:37:0:
```
   |
37 |     description = "A library to generate entity fingerprints";
   | ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/extractcode/libarchive.nix:13:3:
```
   |
13 | , pytestCheckHook
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
