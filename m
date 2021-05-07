From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: Add dependencies for 3.0.5
Date: Fri, 07 May 2021 22:39:15 +0000
Message-ID: <122112.c834830233@nixpkgs.nixlore.dev>
In-Reply-To: <122112@nixpkgs.nixlore.dev>
References: <122112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122112#issuecomment-834830233
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122112` at f29655d4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.textacy

  4 packages built successfully:

- python38Packages.pathy
- python38Packages.spacy
- python38Packages.spacy_legacy
- python39Packages.spacy_legacy

  7 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'catalogue>=0.0.7,<1.1.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/spacy/default.nix:82:0:
```
   |
82 |     description = "Industrial-strength Natural Language Processing (NLP) with Python and Cython";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/spacy/legacy.nix:19:0:
```
   |
19 |     description = "A Path interface for local and cloud bucket storage";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pathy/default.nix:30:0:
```
   |
30 |     description = "A Path interface for local and cloud bucket storage";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'plac>=0.9.6,<1.2.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/spacy/default.nix:82:0:
```
   |
82 |     description = "Industrial-strength Natural Language Processing (NLP) with Python and Cython";
   | ^
```
- warning: unused-argument

Unused argument: `dataclasses`.
Near pkgs/development/python-modules/pathy/default.nix:5:3:
```
  |
5 | , dataclasses
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'thinc>=7.4.1,<7.5.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/spacy/default.nix:82:0:
```
   |
82 |     description = "Industrial-strength Natural Language Processing (NLP) with Python and Cython";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'srsly>=1.0.2,<1.1.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/spacy/default.nix:82:0:
```
   |
82 |     description = "Industrial-strength Natural Language Processing (NLP) with Python and Cython";
   | ^
```
--------

Result of `nixpkgs-review pr 122112` at f29655d4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.textacy

  3 packages built successfully:

- python38Packages.pathy
- python38Packages.spacy_legacy
- python39Packages.spacy_legacy

  3 suggestions:

- warning: unused-argument

Unused argument: `dataclasses`.
Near pkgs/development/python-modules/pathy/default.nix:5:3:
```
  |
5 | , dataclasses
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pathy/default.nix:30:0:
```
   |
30 |     description = "A Path interface for local and cloud bucket storage";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/spacy/legacy.nix:19:0:
```
   |
19 |     description = "A Path interface for local and cloud bucket storage";
   | ^
```
