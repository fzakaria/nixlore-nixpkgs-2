From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 19 Nov 2024 19:35:18 +0000
Message-ID: <260754.c2486587078@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2486587078
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Daholli I'm running my RPi5 for a while on NixOS now, booting from UEFI [1] with the vendor 6.6 LTS kernel [2] from @leo60228's nix-rpi5 flake [3].
> > [1] https://github.com/worproject/rpi5-uefi
> > [2] https://github.com/raspberrypi/linux/releases/tag/stable_20241008
> > [3] https://gitlab.com/vriska/nix-rpi5
> 
> I am just so confused by setting up the uefi-bootloader, supposedly there should be a menu/loading bar, but neither of them show up for me, I was just wondering if anyone else ran into that issue

I've used [nix-community/raspberry-pi-nix](https://github.com/nix-community/raspberry-pi-nix) for my Pi 5s. Works perfectly for my use-case (hosts a small k3s cluster) and it was farely easy to setup.
