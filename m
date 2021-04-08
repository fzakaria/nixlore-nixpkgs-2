From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.5.1 -> 1.6.0
Date: Thu, 08 Apr 2021 06:52:43 +0000
Message-ID: <118780.c815499942@nixpkgs.nixlore.dev>
In-Reply-To: <118780@nixpkgs.nixlore.dev>
References: <118780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118780#issuecomment-815499942
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118780` at 804a790a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- sway
- sway-contrib.grimshot
- sway-contrib.inactive-windows-transparency
- sway-unwrapped
- waybar

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:21:5:
```
   |
21 |     ./load-configuration-from-etc.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:20:5:
```
   |
20 |     ./sway-config-no-nix-store-references.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 118780` at 804a790a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- sway
- sway-contrib.grimshot
- sway-contrib.inactive-windows-transparency
- sway-unwrapped
- waybar

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:20:5:
```
   |
20 |     ./sway-config-no-nix-store-references.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:21:5:
```
   |
21 |     ./load-configuration-from-etc.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
