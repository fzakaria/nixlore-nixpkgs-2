From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.0.6 -> 4.1.3
Date: Thu, 06 May 2021 09:17:41 +0000
Message-ID: <121893.c833371649@nixpkgs.nixlore.dev>
In-Reply-To: <121893@nixpkgs.nixlore.dev>
References: <121893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121893#issuecomment-833371649
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121893` at 5220d4e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ib-controller <https://gist.github.com/1aa1ec368043b3cf8b102e5c28ea43cc>

  2 packages built successfully:

- run-scaled
- xpra

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:18:7:
```
   |
18 |       ./0005-support-for-30-bit-depth-in-dummy-driver.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:16:7:
```
   |
16 |       ./0002-Constant-DPI.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:41:5:
```
   |
41 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:17:7:
```
   |
17 |       ./0003-fix-pointer-limits.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:46:5:
```
   |
46 |     ./fix-41106.patch
   |     ^
```
- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/tools/X11/xpra/default.nix:1:18:
```
  |
1 | { lib, fetchurl, callPackage, substituteAll, python3, pkg-config, writeText
  |                  ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121893` at 1a014de7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ib-controller <https://gist.github.com/a8a119ecad62d9181065de6c0ee25ff6>

  2 packages built successfully:

- run-scaled
- xpra

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:18:7:
```
   |
18 |       ./0005-support-for-30-bit-depth-in-dummy-driver.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:16:7:
```
   |
16 |       ./0002-Constant-DPI.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:17:7:
```
   |
17 |       ./0003-fix-pointer-limits.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/X11/xpra/default.nix:46:5:
```
   |
46 |     ./fix-41106.patch  # https://github.com/NixOS/nixpkgs/issues/41106
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
