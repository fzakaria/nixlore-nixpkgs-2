From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: fix Darwin by applying an additional patch from Brew
Date: Thu, 13 May 2021 14:17:33 +0000
Message-ID: <122832.c840592541@nixpkgs.nixlore.dev>
In-Reply-To: <122832@nixpkgs.nixlore.dev>
References: <122832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122832#issuecomment-840592541
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122832` at a474001e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- autofs5
- fakeroot
- hylafaxplus
- sssd

--------

Result of `nixpkgs-review pr 122832` at a474001e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- autofs5
- cdesktopenv
- fakeroot
- hylafaxplus
- sssd
- virtualboxWithExtpack

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/system/fakeroot/default.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/system/fakeroot/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/system/fakeroot/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/fakeroot/default.nix:32:3:
```
   |
32 |   buildInputs = [ getopt gnused ]
   |   ^
```
