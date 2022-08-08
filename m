From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberrypi 400: eth0: failed to connect to PHY
Date: Mon, 08 Aug 2022 08:46:35 +0000
Message-ID: <183019.c1207841574@nixpkgs.nixlore.dev>
In-Reply-To: <183019@nixpkgs.nixlore.dev>
References: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019#issuecomment-1207841574
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could boot a rpi 4b without issues (and with ethernet working) using the same image, so I guess the problem is pi 400 specific...
I think this is the important error message: `[    1.405791] mdio_bus unimac-mdio--19: MDIO device at address 1 is missing.
`
I'm trying to use a variation of firmwares and kernels but my noobness in nix is impeding my progress 

`boot.kernelPackages = pkgs.linuxPackages_rpi4;` problem occurs
`boot.kernelPackages = pkgs.linuxPackages_latest;` problem occurs
