From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 27 Apr 2022 08:41:28 +0000
Message-ID: <125354.c1110722430@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1110722430
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this Pi4? Do you also use toplevel module which configures rpi specific kernel ([https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/default.nix#L15](https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/default.nix?rgh-link-date=2022-04-26T16%3A09%3A29Z#L15))?

Yes and yes

> Does the newer copy match the kernel version?

Yep `linuxPackages_rpi4` is now 5.15 so I pulled the config from 5.15.y

https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=rpi4

https://github.com/06kellyjac/nixos-hardware/blob/rpi-poe/raspberry-pi/4/poe-hat.nix#L18-L167

---

I'm very tempted to apply the revert commit just to get it working again but I'd rather have it fixed properly, especially ahead of 22.05
