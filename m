From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: fix CVE-2021-3407
Date: Sat, 20 Mar 2021 16:16:27 +0000
Message-ID: <117040.c803397363@nixpkgs.nixlore.dev>
In-Reply-To: <117040@nixpkgs.nixlore.dev>
References: <117040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117040#issuecomment-803397363
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117040` at 206e3f40 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- cups-filters <https://gist.github.com/2ea452a7751847c61afe1b397ea72526>
- llpp <https://gist.github.com/8099fe2f5ffa663ba766610196a3aaff>
- mcomix3 <https://gist.github.com/b918a569641363db5ae7beea7a147038>
- mupdf <https://gist.github.com/706b8f5835a59b4c1e29b350f69c285b>
- python38Packages.pymupdf <https://gist.github.com/c7e998d497cc10ee519ddaae901e50fa>
- python39Packages.pymupdf <https://gist.github.com/a896225d339144f8a58f923412e954f9>
- splix <https://gist.github.com/093bde2c88f10257e94d81b4e4efe72e>
- system-config-printer <https://gist.github.com/7ce5147b01791f17f938011586ae0fb6>
- termpdfpy <https://gist.github.com/6c6204a9aca931fea5b3dda8ffcaec8e>
- zathura

  5 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/misc/mupdf/default.nix:55:3:
```
   |
55 |   makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:31:5:
```
   |
31 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:36:5:
```
   |
36 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:41:5:
```
   |
41 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 117040` at 206e3f40 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- cups-filters <https://gist.github.com/e93b9b71e6906049ae3170c03a80db1d>
- llpp <https://gist.github.com/dab06c8869e7419b2c0056be21d7a47b>
- mcomix3 <https://gist.github.com/7a2e30c5bd48e8d98b7dbbb43d957d00>
- mupdf <https://gist.github.com/c261eb16d0e44ed84f47d86c04fe2ddf>
- python38Packages.pymupdf <https://gist.github.com/c563a76010c0f95da60753e64ea80d2e>
- python39Packages.pymupdf <https://gist.github.com/ab6687406b9ba32f08cfba50ed68208d>
- splix <https://gist.github.com/4fe16166624b33427c0265818cea74e0>
- system-config-printer <https://gist.github.com/0281ce54db4213a34a2c04215d47c635>
- termpdfpy <https://gist.github.com/b81abb24899ae92eb5326440e9d30691>
- zathura

  5 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/misc/mupdf/default.nix:55:3:
```
   |
55 |   makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:31:5:
```
   |
31 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:36:5:
```
   |
36 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/mupdf/default.nix:41:5:
```
   |
41 |     (fetchpatch {
   |     ^
```
