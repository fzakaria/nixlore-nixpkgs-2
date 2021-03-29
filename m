From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypandoc: vendor patches, test w/o pandoc-citeproc
Date: Mon, 29 Mar 2021 14:46:10 +0000
Message-ID: <117938.c809439903@nixpkgs.nixlore.dev>
In-Reply-To: <117938@nixpkgs.nixlore.dev>
References: <117938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117938#issuecomment-809439903
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117938` at c73d9fb0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc

  8 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/apostrophe/default.nix:48:5:
```
   |
48 |     license = licenses.gpl3;
   |     ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/editors/apostrophe/default.nix:26:3:
```
   |
26 |   nativeBuildInputs = [ meson ninja cmake pkg-config desktop-file-utils
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:21:5:
```
   |
21 |     ./skip-tests.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./new-pandoc-headings.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:21:5:
```
   |
21 |     ./skip-tests.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./new-pandoc-headings.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 117938` at c73d9fb0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc

  8 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/editors/apostrophe/default.nix:26:3:
```
   |
26 |   nativeBuildInputs = [ meson ninja cmake pkg-config desktop-file-utils
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/apostrophe/default.nix:48:5:
```
   |
48 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:21:5:
```
   |
21 |     ./skip-tests.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./new-pandoc-headings.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:21:5:
```
   |
21 |     ./skip-tests.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./new-pandoc-headings.patch
   |     ^
```
