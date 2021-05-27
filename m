From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] openvpn: 2.5.0 -> 2.5.2, openvpn_24: 2.4.9 -> 2.4.11
Date: Thu, 27 May 2021 23:54:47 +0000
Message-ID: <124707.c850015551@nixpkgs.nixlore.dev>
In-Reply-To: <124707@nixpkgs.nixlore.dev>
References: <124707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124707#issuecomment-850015551
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124707` at 88144f9b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt514.plasma-nm <https://gist.github.com/9aa0a566e209b5ee53f8708a8b39a5d6>
- openvpn-auth-ldap <https://gist.github.com/8221a29d61fdc6c4cde23456d0f17c02>

  1 package skipped due to time constraints:

- libsForQt512.plasma-nm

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

Result of `nixpkgs-review pr 124707` at 88144f9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt514.plasma-nm <https://gist.github.com/cfc9853b3c0f54c03758d2e1b50c93a9>
- openvpn-auth-ldap <https://gist.github.com/a9e837634bd1dc4cbc0752d023fa58fc>

  1 package skipped due to time constraints:

- libsForQt512.plasma-nm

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
