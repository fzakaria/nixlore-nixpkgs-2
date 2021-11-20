From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 05:41:38 +0000
Message-ID: <146725.c974599016@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#issuecomment-974599016
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The SPI image could be pre-processed to be combined too. Maybe it _should_, even.
> 
> Using `sf erase` is not necessary, and is largely cargo-culted AFAIK. There's also `sf update` that can be used to reduce unneeded writes to the backing storage. [I'm using `sf update` in the "brick safe~ish" update method here.](https://github.com/Tow-Boot/Tow-Boot/blob/00f2cce0e270f87e8f013e476ef5db8e0f79e3b7/support/builders/spi-installer/default.nix#L31-L150)

I'll have a look into these. Regarding pre-processing/combining the SPI image, ideally I guess I would submit that upstream, but I have no idea how to do that. For now I'll just add it to our derivation.
