From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 14 Jan 2025 08:57:13 +0000
Message-ID: <260754.c2589356951@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2589356951
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What image do you write onto the nvme with the use of rpi-imager? Is it the sdcard image produced by .#nixosConfigurations.bramble-test-5.config.system.build.sdImage?

Yes, you can write that to an NVMe drive and it'll boot as is.

> Do you later resize your partitions to fill the nvme?

The SD image setup is made to ~~[do this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image.nix#L289)~~ [do this](https://github.com/nix-community/raspberry-pi-nix/blob/master/sd-image/sd-image.nix#L253) so you shouldn't have to.
