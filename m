From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Wed, 24 May 2023 05:18:39 +0000
Message-ID: <123725.c1560471716@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1560471716
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tstat That looks promising. Is there any guide to migrating an existing deploy onto your `raspberry-pi-nix` approach? I don't know much at all about the Linux booting process and I'm leery about just changing the way an existing system boots because if it gets screwed up I don't know how to fix it.

Right now my system is configured to use `nixos-hardware.nixosModules.raspberry-pi-4` and then sets `boot.kernelPackages = pkgs.linuxPackages`. It looks like this is using `boot.loader.generic-extlinux-compatible` (that's what `nixos-hardware` sets, though I've noticed there's a separate `boot.loader.raspberryPi` and I don't know what the difference is or why `nixos-hardware` doesn't set that).
