From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efivar: 37 -> 38, efibootmgr: 17 -> 18
Date: Mon, 31 Oct 2022 15:08:09 +0000
Message-ID: <198789.c1297232877@nixpkgs.nixlore.dev>
In-Reply-To: <198789@nixpkgs.nixlore.dev>
References: <198789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198789#issuecomment-1297232877
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198789` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- discover
- gnome-firmware-updater
- libsForQt512.discover
- libsForQt514.discover

13 packages built:

- efibootmgr
- efivar
- fwupd
- gnome-firmware
- gnome.gnome-software
- libsForQt5.discover
- mokutil
- pantheon.elementary-greeter
- pantheon.switchboard-plug-about
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- system76-firmware

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fwupd:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

libsForQt5.discover:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.
