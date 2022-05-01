From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 16:54:59 +0000
Message-ID: <161788.c1114282924@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114282924
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The GIGABYTE Z390 UD BIOS (version F6) menu shows "Linux Boot Manager" and "UEFI OS" as options and they actually boots the system. Might not be related to the new installer. Have used BIOS before with GRUB.

Not sure why it would show two options. I'm testing a new install with the same options on my system now and will let you know what happens. But for bootloader installation, nothing is changed past enabled systemd boot and running `nixos-install`. Did you boot the installer in UEFI mode?
