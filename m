From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to put NixOS on BTRFS Root on Raspberry Pi?
Date: Mon, 07 Nov 2022 23:28:09 +0000
Message-ID: <133435.c1306367594@nixpkgs.nixlore.dev>
In-Reply-To: <133435@nixpkgs.nixlore.dev>
References: <133435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133435#issuecomment-1306367594
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have most of this working at <https://github.com/n8henrie/nixos-btrfs-pi>, so I'm going to close.

I didn't ever figure out [booting directly from a zstd-compressed `@boot` subvolume](https://discourse.nixos.org/t/btrfs-pi-wont-boot-from-compressed-subvolume/18462/5), even though `u-boot` supports both zstd and btrfs, and [the `u-boot` maintainers seem to think it should work](https://lists.denx.de/pipermail/u-boot/2022-May/484855.html):

> Anyway to me that sounds like a nixOS problem rather then a U-Boot problem

However it does boot from an uncompressed BTRFS subvolume, and if booting from FAT instead it even supports advanced features like `data=DUP`.
