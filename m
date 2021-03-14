From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: fixing x11 and gl disabling
Date: Sun, 14 Mar 2021 10:03:04 +0000
Message-ID: <116295.c798880014@nixpkgs.nixlore.dev>
In-Reply-To: <116295@nixpkgs.nixlore.dev>
References: <116295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116295#issuecomment-798880014
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116295` at bd08ba4c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- cups-filters <https://gist.github.com/dcf842cbcf06a0d96b52bbf38ab077a1>
- llpp <https://gist.github.com/37d824d59d595d222ed2945c1708a6df>
- mcomix3 <https://gist.github.com/906eb2aa09ecc1a27c764e1f0af8bc16>
- mupdf <https://gist.github.com/f60aa7ab1ae55f085306b4269f99e894>
- python38Packages.pymupdf <https://gist.github.com/b23313d2ffc10ade598c2d638ac9f6a7>
- python39Packages.pymupdf <https://gist.github.com/52e7d3d636b324a3f31f6e5e60105ad2>
- splix <https://gist.github.com/3086792009fbe3d68cd2a758f77216a5>
- system-config-printer <https://gist.github.com/54cad7a01c767f85eb61af4417b0c185>
- termpdfpy <https://gist.github.com/ae690380b63853d9f8889baf168dc1b6>
- zathura

  4 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/misc/mupdf/default.nix:51:3:
```
   |
51 |   makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ]
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:32:5:
```
   |
32 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:37:5:
```
   |
37 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 116295` at bd08ba4c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- cups-filters <https://gist.github.com/26ed22eddc1ce1f0532b3aae09b00e70>
- llpp <https://gist.github.com/2dad07ddaa85de9df0f0c5b37f5abfa0>
- mcomix3 <https://gist.github.com/b76e9335da2c0bbee9f6085b4673c699>
- mupdf <https://gist.github.com/4de423f4576b9e182f477b1e45eca5df>
- python38Packages.pymupdf <https://gist.github.com/4e9945bcfd617d2d1d68ac8902424bf3>
- python39Packages.pymupdf <https://gist.github.com/472f5f0fb71fbd52a032f4893fb375a4>
- splix <https://gist.github.com/a83275d2afbe0fe2eda0324e6111ec94>
- system-config-printer <https://gist.github.com/c20743fcf24a4c94ecbbe45849af4b7e>
- termpdfpy <https://gist.github.com/74a84c9b5eb85d41bd466f4cecf8df0c>
- zathura

  4 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/misc/mupdf/default.nix:51:3:
```
   |
51 |   makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ]
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:32:5:
```
   |
32 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:37:5:
```
   |
37 |     (fetchpatch {
   |     ^
```
