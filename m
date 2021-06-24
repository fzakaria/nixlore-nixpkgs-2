From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6 -> 1.6.1
Date: Thu, 24 Jun 2021 21:45:59 +0000
Message-ID: <128036.c867972329@nixpkgs.nixlore.dev>
In-Reply-To: <128036@nixpkgs.nixlore.dev>
References: <128036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128036#issuecomment-867972329
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128036` at 73d7f08b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- sway
- sway-contrib.grimshot
- sway-contrib.inactive-windows-transparency
- sway-unwrapped
- waybar

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/window-managers/sway/default.nix:24:5:
```
   |
24 |     ./load-configuration-from-etc.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/window-managers/sway/default.nix:26:5:
```
   |
26 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/window-managers/sway/default.nix:23:5:
```
   |
23 |     ./sway-config-no-nix-store-references.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 128036` at 73d7f08b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- sway
- sway-contrib.grimshot
- sway-contrib.inactive-windows-transparency
- sway-unwrapped
- waybar

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/window-managers/sway/default.nix:23:5:
```
   |
23 |     ./sway-config-no-nix-store-references.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/window-managers/sway/default.nix:26:5:
```
   |
26 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/window-managers/sway/default.nix:24:5:
```
   |
24 |     ./load-configuration-from-etc.patch
   |     ^
```
