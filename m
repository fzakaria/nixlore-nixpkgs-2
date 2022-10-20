From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obsidian: enable wayland flag if NIXOS_OZONE_WL is set
Date: Thu, 20 Oct 2022 23:29:33 +0000
Message-ID: <196992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196992
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added conditional flag similar to other electron apps (*sigh*). Not sure if `--enable-features=WaylandWindowDecorations` is applicable to Obsidian, but it doesn't seem to have an effect on sway. Possibly it is desirable in Gnome or KDE, but I suspect obsidian doesn't need it since it has inline decorations.

Still not switching DPI correctly on mixed-DPI setups, but it's not worse than with X11

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196992
base-commit: dd2351ee2f2671d2f2216dd843e4997060eb9576
