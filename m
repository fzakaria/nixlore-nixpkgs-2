From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Sun, 03 Dec 2023 02:18:15 +0000
Message-ID: <243026.c1837312247@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1837312247
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Booted into a 23.11 recovery image, `nixos-enter`, enabled `efiInstallAsRemovable`, `sudo nixos-rebuild --install-bootloader switch` without errors -- the grub error above is gone and I see part of stage 1, but then I get a blank HDMI screen and a system that never comes up.

May just be a Pi4 or ZFS issue I guess.

Sigh.
