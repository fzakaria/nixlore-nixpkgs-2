From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: 2.5.0 -> 2.5.2, openvpn_24: 2.4.9 -> 2.4.11
Date: Sun, 23 May 2021 14:41:07 +0000
Message-ID: <124154.c846573857@nixpkgs.nixlore.dev>
In-Reply-To: <124154@nixpkgs.nixlore.dev>
References: <124154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124154#issuecomment-846573857
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124154` at e2df9554 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-nm
- libsForQt514.plasma-nm

  1 package failed to build:

- openvpn-auth-ldap <https://gist.github.com/c0e9dddbf87f5728a5d5730b363fc17e>

  12 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- crowbar
- networkmanager-openvpn (gnome.networkmanager-openvpn)
- libsForQt5.plasma-nm (libsForQt515.plasma-nm ,plasma5Packages.plasma-nm)
- openvpn
- openvpn_24
- protonvpn-cli
- protonvpn-gui

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124154` at e2df9554 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-nm
- libsForQt514.plasma-nm

  1 package failed to build:

- openvpn-auth-ldap <https://gist.github.com/e3bff05e59ba6b1a89e02e516be2b7c0>

  12 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- crowbar
- networkmanager-openvpn (gnome.networkmanager-openvpn)
- libsForQt5.plasma-nm (libsForQt515.plasma-nm ,plasma5Packages.plasma-nm)
- openvpn
- openvpn_24
- protonvpn-cli
- protonvpn-gui

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/openvpn/default.nix:72:11:
```
   |
72 |           license = licenses.gpl2;
   |           ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
