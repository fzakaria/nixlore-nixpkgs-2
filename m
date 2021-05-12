From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlb: 0.3.0 -> 0.3.1
Date: Wed, 12 May 2021 06:55:08 +0000
Message-ID: <122682.c839514295@nixpkgs.nixlore.dev>
In-Reply-To: <122682@nixpkgs.nixlore.dev>
References: <122682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122682#issuecomment-839514295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122682` at 10f5b650 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- libsForQt5.discover <https://gist.github.com/214725bec55b0f4d557695b24956ffd1> (libsForQt515.discover ,plasma5Packages.discover)

  4 packages built successfully:

- fwupd
- gnome-firmware-updater
- gnome.gnome-software
- libxmlb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122682` at 10f5b650 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- libsForQt5.discover <https://gist.github.com/64ab142482a0539bd487c1124c0eed81> (libsForQt515.discover ,plasma5Packages.discover)

  4 packages built successfully:

- fwupd
- gnome-firmware-updater
- gnome.gnome-software
- libxmlb

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libxmlb/default.nix:30:5:
```
   |
30 |     ./installed-tests-path.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
