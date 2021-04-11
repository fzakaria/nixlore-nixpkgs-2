From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] syncthing: add patch for CVE-2021-21404
Date: Sun, 11 Apr 2021 17:02:16 +0000
Message-ID: <119167.c817338984@nixpkgs.nixlore.dev>
In-Reply-To: <119167@nixpkgs.nixlore.dev>
References: <119167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119167#issuecomment-817338984
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119167` at 597cc4b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- qsyncthingtray
- syncthing
- syncthing-cli
- syncthing-discovery
- syncthing-gtk
- syncthing-relay

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:21:9:
```
   |
21 |         ./add-stcli-target.patch
   |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:22:9:
```
   |
22 |         (fetchpatch {
   |         ^
```
--------

Result of `nixpkgs-review pr 119167` at 597cc4b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- qsyncthingtray
- syncthing
- syncthing-cli
- syncthing-discovery
- syncthing-gtk
- syncthing-relay

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:21:9:
```
   |
21 |         ./add-stcli-target.patch
   |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:22:9:
```
   |
22 |         (fetchpatch {
   |         ^
```
