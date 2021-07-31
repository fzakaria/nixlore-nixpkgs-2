From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytesseract: 0.3.7 -> 0.3.8
Date: Sat, 31 Jul 2021 16:14:17 +0000
Message-ID: <132222.c890370426@nixpkgs.nixlore.dev>
In-Reply-To: <132222@nixpkgs.nixlore.dev>
References: <132222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132222#issuecomment-890370426
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132222` at 45547332 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pytesseract
- python39Packages.pytesseract

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytesseract/default.nix:28:0:
```
   |
28 |     description = "A Python wrapper for Google Tesseract";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pytesseract/default.nix:13:5:
```
   |
13 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 132222` at 45547332 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pytesseract
- python39Packages.pytesseract

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytesseract/default.nix:28:0:
```
   |
28 |     description = "A Python wrapper for Google Tesseract";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pytesseract/default.nix:13:5:
```
   |
13 |     (substituteAll {
   |     ^
```
