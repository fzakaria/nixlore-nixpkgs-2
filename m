From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable AQTION
Date: Mon, 29 Mar 2021 19:19:15 +0000
Message-ID: <117959.c809644162@nixpkgs.nixlore.dev>
In-Reply-To: <117959@nixpkgs.nixlore.dev>
References: <117959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117959#issuecomment-809644162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on `linuxPackages_latest` on master and the kmod is just available.
```
 ❯ modinfo aquantia                                                                                                                                                                                                                                                                                                                                                                                       root@gaia 21:17:54
filename:       /run/booted-system/kernel-modules/lib/modules/5.11.7/kernel/drivers/net/phy/aquantia.ko.xz
license:        GPL v2
author:         Shaohui Xie <Shaohui.Xie@freescale.com>
description:    Aquantia PHY driver
alias:          mdio:0000001110100001101101001011????
alias:          mdio:0000001110100001101101011100????
alias:          mdio:0000001110100001101101001110????
alias:          mdio:0000001110100001101101001101????
alias:          mdio:0000001110100001101101001010????
alias:          mdio:0000001110100001101101000110????
alias:          mdio:0000001110100001101101000100????
depends:        libphy
retpoline:      Y
intree:         Y
name:           aquantia
vermagic:       5.11.7 SMP mod_unload 
```
It is also available on `linuxPackages` on NixOS 20.09:
```
# modinfo aquantia
filename:       /run/current-system/kernel-modules/lib/modules/5.4.107/kernel/drivers/net/phy/aquantia.ko.xz
license:        GPL v2
author:         Shaohui Xie <Shaohui.Xie@freescale.com>
description:    Aquantia PHY driver
alias:          mdio:0000001110100001101101001011????
alias:          mdio:0000001110100001101101011100????
alias:          mdio:0000001110100001101101001110????
alias:          mdio:0000001110100001101101001101????
alias:          mdio:0000001110100001101101001010????
alias:          mdio:0000001110100001101101000110????
alias:          mdio:0000001110100001101101000100????
depends:        libphy
retpoline:      Y
intree:         Y
name:           aquantia
vermagic:       5.4.107 SMP mod_unload 
```
