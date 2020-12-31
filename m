From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update firmware partition with generic-extlinux-compatible
Date: Thu, 31 Dec 2020 14:14:07 +0000
Message-ID: <108048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the aarch64 sdimage to install NixOS to a raspberry pi 3, and using u-boot with generic-extlinux-compitable bootloader module, there is no way to update the files in the firmware partition.

One possibility is using populateFirmwareCommands and run it at system activation with the firmware partition mounted.
It might also be possible to dd a fresh filesystem to the whole partition, as long as the firmwareSize matches.

CC @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108048
