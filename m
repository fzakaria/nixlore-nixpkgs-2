From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 14 Jan 2025 06:51:45 +0000
Message-ID: <260754.c2589159720@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2589159720
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am trying to also boot from nvme but there are some parts that are unclear for me. 
What image do you write onto the nvme with the use of `rpi-imager`? Is it the sdcard image produced by `.#nixosConfigurations.bramble-test-5.config.system.build.sdImage`? Do you later resize your partitions to fill the nvme? Or do you write the bare nixos image there and only copy the boot partition from the sd-card ?@gk5885 @b-m-f 

I tried installing it manually (`nixos-install`) with the partitioning made by disko (just `boot`, `root` and `swap`) but I never got it to work. The rpi bootloader somehow cannot find the boot partition. I will try later with the uboot.

Also did anyone managed to run zfs on rpi5? I would love to get my impermanence setup there.
