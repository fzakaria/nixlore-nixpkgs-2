From: "celesrenata" <celesrenata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sat, 27 Apr 2024 04:43:16 +0000
Message-ID: <260754.c2080359232@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2080359232
X-GitHub-Login: celesrenata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have installed NixOS on my rpi5 but the gpu doesn't work, it just uses llvmpipe. i have set `dtoverlay=vc4-kms-v3d-pi5` in `/boot/config.txt` and changed to device tree mode It would be appreciated if someone could provide a example config with the gpu working
> flake.nix
> configuration.nix
> rpi.nix

I was also fighting the GPU issue, figured it out today!

We're forgetting to include the raspberrypi overlay.

I threw some more instructions up here https://github.com/celesrenata/nix-flakes/tree/rpi5/README.md

Hopefully they help somebody!
