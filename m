From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos 22.05 GUI installer's manual partition creation is ... broken
Date: Tue, 31 May 2022 13:59:22 +0000
Message-ID: <175608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175608
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nixos 22.05 GUI installer's manual partition creation is ... broken.

When trying to clear disk create partition setup:
 LUKS -> LVM -> (root + swap)

it crashes just after creating a VG.

If the partition has been pre-created (e.g. via gparted) it doesnt crash, but doesnt give any way to create the actual root + swap partitions - all buttons are grey.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175608
