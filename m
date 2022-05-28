From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 22:22:36 +0000
Message-ID: <175128.rc884184569@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884184569
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
>  ```
> -Using the \'raw\' `rdiskN` device instead of `diskN` completes in
> +Be careful to replace `sdX` with the correct device! You can use the `lsblk`
> +command to get a list of block devices and their sizes.
> +
> +## Creating bootable USB flash drive from Terminal on macOS {#sec-booting-from-usb-macos}
> +
> +Use the `dd` utility to write the image to the USB flash drive. Unmount the disk before.

That last sentence feels *off*. It should anyway probably be written before the instruction to use `dd`. Something like *make sure the drive is unmounted.*, or any other preferred formulation.

This is probably needed in the Linux instructions too.
