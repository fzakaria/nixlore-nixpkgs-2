From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Mon, 26 Jul 2021 02:46:59 +0000
Message-ID: <131526.c886330375@nixpkgs.nixlore.dev>
In-Reply-To: <131526@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#issuecomment-886330375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131526` at c3c8ba42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- python38Packages.dragonfly
- python38Packages.kaldi-active-grammar
- python39Packages.dragonfly
- python39Packages.kaldi-active-grammar

  2 packages built successfully:

- python38Packages.ush
- python39Packages.ush

  10 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/kaldi-active-grammar/default.nix:37:5:
```
   |
37 |     ./0002-exec-path.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/kaldi-active-grammar/default.nix:38:5:
```
   |
38 |     (substituteAll {
   |     ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/kaldi-active-grammar/default.nix:4:3:
```
  |
4 | , pytest
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/kaldi-active-grammar/default.nix:36:5:
```
   |
36 |     ./0001-stub.patch
   |     ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/kaldi-active-grammar/default.nix:13:3:
```
   |
13 | , python
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dragonfly/default.nix:73:0:
```
   |
73 |     description =
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/dragonfly/default.nix:76:5:
```
   |
76 |     license = licenses.lgpl3;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ush/default.nix:14:0:
```
   |
14 |     description = "Powerful API for invoking with external commands";
   | ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/dragonfly/default.nix:16:3:
```
   |
16 | , pytestCheckHook
   |   ^
```
- warning: unused-argument

Unused argument: `tree`.
Near pkgs/development/python-modules/kaldi-active-grammar/default.nix:11:3:
```
   |
11 | , tree
   |   ^
```
--------

Result of `nixpkgs-review pr 131526` at 9f9b3568 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- python38Packages.dragonfly
- python38Packages.kaldi-active-grammar
- python39Packages.dragonfly
- python39Packages.kaldi-active-grammar

  2 packages built successfully:

- python38Packages.ush
- python39Packages.ush
