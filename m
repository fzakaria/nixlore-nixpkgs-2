From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.5.6 -> 2.5.8
Date: Tue, 01 Nov 2022 10:48:29 +0000
Message-ID: <198902.r1163151933@nixpkgs.nixlore.dev>
In-Reply-To: <198902@nixpkgs.nixlore.dev>
References: <198902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198902#pullrequestreview-1163151933
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 198902` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.plasma-nm
- libsForQt514.plasma-nm

14 packages built:

- CuboCore.coretoppings
- calyx-vpn
- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- crowbar
- networkmanager-openvpn (gnome.networkmanager-openvpn)
- libsForQt5.plasma-nm (libsForQt515.plasma-nm ,plasma5Packages.plasma-nm)
- openvpn
- openvpn-auth-ldap
- protonvpn-cli_2
- riseup-vpn

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libsForQt5.plasma-nm:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
