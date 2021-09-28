From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Tue, 28 Sep 2021 08:52:18 +0000
Message-ID: <135828.c928989971@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928989971
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the U-Boot hack worked. I've pushed it here: https://github.com/K900/u-boot and I'm not sure how to get it upstreamed now (or if we even should).

I've also uploaded a patched U-Boot binary, built from latest nixos-unstable with this patch applied, to https://static.0upti.me/pi4/u-boot-rpi4.bin (or of course, you're welcome to build your own). You should be able to simply drop it into your firmware partition and boot without any sort of device tree hacks on the OS side.

Edit: simplified the code slightly
