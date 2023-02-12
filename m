From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: Cannot add extra options to submenu
Date: Sun, 12 Feb 2023 10:02:09 +0000
Message-ID: <215952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215952
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS has options to add extra flags to the generated grub menuentries (boot.loader.grub.subEntryOptions and boot.loader.grub.entryOptions).

The submenu that contains the previous NixOS profiles doesn't have a way to customize the same set of options. This means there's no way to control authentication of previous system profiles in the Grub menu. Or to allow unauthenticated users to select them.

Documentation for the available options: https://www.gnu.org/software/grub/manual/grub/html_node/submenu.html

There could be a new NixOS option called "boot.loader.grub.subMenuOptions". This would insert submenu options here: https://github.com/NixOS/nixpkgs/blob/d1cd9f140292aa8cdd77433a793e173731101473/nixos/modules/system/boot/loader/grub/install-grub.pl#L558

### Expected behavior
NixOS provides a way to add options to the generated grub submenu.

### Metadata
nixpkgs master @ d1cd9f14029

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215952
