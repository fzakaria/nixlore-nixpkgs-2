From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Sun, 16 May 2021 09:17:57 +0000
Message-ID: <123208.c841790792@nixpkgs.nixlore.dev>
In-Reply-To: <123208@nixpkgs.nixlore.dev>
References: <123208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208#issuecomment-841790792
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123208` at 409533f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- python38Packages.dawg-python
- python38Packages.pymorphy2
- python38Packages.pymorphy2-dicts-ru
- python38Packages.spacy-alignments
- python38Packages.spacy-transformers
- python38Packages.spacy_pkuseg
- python39Packages.dawg-python
- python39Packages.pymorphy2
- python39Packages.pymorphy2-dicts-ru
- python39Packages.spacy-alignments
- python39Packages.spacy_pkuseg

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy2/dicts-ru.nix:18:0:
```
   |
18 |     description = "Russian dictionaries for pymorphy2";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/dawg-python/default.nix:19:0:
```
   |
19 |     description = "Pure Python reader for DAWGs created by dawgdic C++ library or DAWG Python extension";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy2/default.nix:30:0:
```
   |
30 |     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
   | ^
```
--------

Result of `nixpkgs-review pr 123208` at 409533f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.spacy-transformers

  10 packages built successfully:

- python38Packages.dawg-python
- python38Packages.pymorphy2
- python38Packages.pymorphy2-dicts-ru
- python38Packages.spacy-alignments
- python38Packages.spacy_pkuseg
- python39Packages.dawg-python
- python39Packages.pymorphy2
- python39Packages.pymorphy2-dicts-ru
- python39Packages.spacy-alignments
- python39Packages.spacy_pkuseg

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy2/dicts-ru.nix:18:0:
```
   |
18 |     description = "Russian dictionaries for pymorphy2";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy2/default.nix:30:0:
```
   |
30 |     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/dawg-python/default.nix:19:0:
```
   |
19 |     description = "Pure Python reader for DAWGs created by dawgdic C++ library or DAWG Python extension";
   | ^
```
