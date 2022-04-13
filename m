From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 14:36:02 +0000
Message-ID: <161788.c1098129750@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1098129750
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has dualbooting with some popular distros (e.g. Manjaro) been tested?

Just tested dual boot with Ubuntu 20.04 LTS. Works fine as expected. Both operating systems boot without issues.
![Screenshot_nixos_2022-04-13_10:30:44](https://user-images.githubusercontent.com/20145996/163204326-65371ba2-f1b1-4e8d-90bc-c1dd1f15a5e2.png)

> Reading https://nixos.org/manual/nixos/stable/#sec-installation-installing, `nixos-generate-config` should default to systemd-boot when booted in UEFI mode so, if the installer does not, it sounds like a regression.

Given dual booting is probably something a lot of users will use, would it not make more sense just to stick with grub across the board? (And maybe add a choice of boot loader later down the line)
