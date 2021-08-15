From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdoc: fix build on darwin
Date: Sun, 15 Aug 2021 11:34:16 +0000
Message-ID: <134141.c899036766@nixpkgs.nixlore.dev>
In-Reply-To: <134141@nixpkgs.nixlore.dev>
References: <134141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134141#issuecomment-899036766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134141` at bcec50df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- catdoc
- catdocx
- python38Packages.recoll
- recoll (python39Packages.recoll)

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/text/catdoc/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/text/catdoc/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/text/catdoc/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 134141` at fb5893ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- catdoc
- catdocx
- python38Packages.recoll
- recoll (python39Packages.recoll)

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/text/catdoc/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/text/catdoc/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/text/catdoc/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
