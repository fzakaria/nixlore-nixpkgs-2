From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.random2: fix build
Date: Sun, 09 May 2021 15:55:28 +0000
Message-ID: <122358.c835833311@nixpkgs.nixlore.dev>
In-Reply-To: <122358@nixpkgs.nixlore.dev>
References: <122358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122358#issuecomment-835833311
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122358` at 6c156950 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.kpat

  7 packages built successfully:

- freecell-solver
- gnome.aisleriot
- libsForQt5.kpat (libsForQt515.kpat ,plasma5Packages.kpat)
- libsForQt514.kpat
- pysolfc
- python38Packages.random2
- python39Packages.random2

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/random2/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/random2/default.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 122358` at 6c156950 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.kpat

  7 packages built successfully:

- freecell-solver
- gnome.aisleriot
- libsForQt5.kpat (libsForQt515.kpat ,plasma5Packages.kpat)
- libsForQt514.kpat
- pysolfc
- python38Packages.random2
- python39Packages.random2

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/random2/default.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/random2/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
