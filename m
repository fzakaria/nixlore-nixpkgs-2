From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.initrd.enable requires manual raid configuration instead of using udev
Date: Wed, 11 Jan 2023 15:00:04 +0000
Message-ID: <210210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210210
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

with the scripting based initrd, raids are just assembled automatically using udev.
with systemd-initrd one needs to manually specify a `mdadmConf` configuration: https://github.com/NixOS/nixpkgs/blob/299534368c59c0fa04eb6f597614cad1edcfab3a/nixos/tests/systemd-initrd-swraid.nix#L22

### Expected behavior

also with systemd-initrd it would be nice if it would just udev rules from mdadm to scan for raids and assemble them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210210
