From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberrypi 400: eth0: failed to connect to PHY
Date: Mon, 08 Aug 2022 13:58:38 +0000
Message-ID: <183019.c1208167509@nixpkgs.nixlore.dev>
In-Reply-To: <183019@nixpkgs.nixlore.dev>
References: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019#issuecomment-1208167509
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the U-Boot docs (https://u-boot.readthedocs.io/en/latest/board/broadcom/raspberrypi.html#raspberry-pi-boards), u-boot should be compiled with rpi_arm64_defconfig to support the pi 400

There does not seem to be a uboot target that would support the pi 400 in here : [pkgs/misc/uboot/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/uboot/default.nix)

I couldn't get a u-boot binary built separately to work yet (unrelated issue similar to https://bugzilla.redhat.com/show_bug.cgi?id=2011423)
