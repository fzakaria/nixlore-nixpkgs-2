From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make stage 1 systemd options visible
Date: Sun, 10 Apr 2022 17:58:20 +0000
Message-ID: <168161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168161
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue to track where we have options that are currently invisible because the initrd is not stable yet:
- [ ] nixos/modules/services/hardware/udev.nix
- [ ] nixos/modules/system/boot/systemd/initrd.nix
- [ ] nixos/modules/tasks/swraid.nix
- [ ] nixos/modules/tasks/lvm.nix

Warnings to emit:

- [ ] hibernation needs to be explicitly enabled
- [ ] LVM2 needs to be explicitly enabled
- [ ] swraid needs to be explicitly enabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168161
