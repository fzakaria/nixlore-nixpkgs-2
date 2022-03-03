From: "bartsch" <bartsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: Add Olimex A20 OLinuXino Lime2 with eMMC
Date: Thu, 03 Mar 2022 16:27:05 +0000
Message-ID: <162605.c1058231075@nixpkgs.nixlore.dev>
In-Reply-To: <162605@nixpkgs.nixlore.dev>
References: <162605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162605#issuecomment-1058231075
X-GitHub-Login: bartsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I made the eMMC version default, because ["Since rev. K all Lime2 boards are equipped with SPI NOR flash."](https://linux-sunxi.org/Olimex_A20-OLinuXino-Lime2#Booting_from_SPI_Flash) and I've a rev. K.
> 
> SPI NOR Flash is unrelated to eMMC.

Then they mix it up on the page I'm linking to, which in turn links to a page talking about eMMC.

> I'm not sure either what you mean by "made the eMMC version default", I don't see a default here, only a new build added. Which is fine.

I've meant, there's an uboot config for the Lime2 without eMMC: ```A20-OLinuXino-Lime2_defconfig```
But, I've used the one with eMMC: ```A20-OLinuXino-Lime2-eMMC_defconfig```
Though, I just named the build: ```ubootA20OlinuxinoLime2```
