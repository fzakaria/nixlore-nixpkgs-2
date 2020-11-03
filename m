From: "mrll" <mrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Tue, 03 Nov 2020 16:50:35 +0000
Message-ID: <92999.c721248856@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-721248856
X-GitHub-Login: mrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, that it works with the GRUB bootloader, just switched to GRUB for this.

For systemd-boot  this functionality currently isn't implemented. The file [systemd-boot-builder.py](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py) only searches for system profiles and their generations.

Is there some documentation about changing / testing NixOS build files? I would like to contribute here, but I have no clue how I can build a vm / system from local sources.
