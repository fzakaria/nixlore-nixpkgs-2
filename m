From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the default configuration for NixOS
Date: Tue, 11 May 2021 19:54:15 +0000
Message-ID: <122605.c839078449@nixpkgs.nixlore.dev>
In-Reply-To: <122605@nixpkgs.nixlore.dev>
References: <122605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122605#issuecomment-839078449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122605` at 00e8e5b1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- sway
- sway-contrib.grimshot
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
--------

Result of `nixpkgs-review pr 122605` at 00e8e5b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- sway
- sway-contrib.grimshot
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
