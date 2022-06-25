From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sat, 25 Jun 2022 18:51:42 +0000
Message-ID: <101454.c1166343186@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#issuecomment-1166343186
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SATA is not working on my side (lspci output is empty).

SATA works for me if I update to a more recent version of uboot and use the `odroid-hc4_defconfig` file which includes `SCSI=y` and `SATA=y`.

https://github.com/u-boot/u-boot/blob/v2022.04/configs/odroid-hc4_defconfig
