From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Thu, 02 Jun 2022 13:14:26 +0000
Message-ID: <175128.rc887938394@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884436286@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884436286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r887938394
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,54 @@
> [...]
> +the `dd` utility to write the image to the USB flash drive:
> +
> +```ShellSession
> +sudo umount /dev/sdX*
> +sudo dd if=<path-to-image> of=/dev/sdX bs=4M
> +```
> +
> +Be careful to replace `sdX` with the correct device! You can use the `lsblk`

i will add instructions to find the correct device as first step.

it's quiet unlikely that someone has `/dev/sdX` AND don't know what they are doing (just executing the command without understanding), but when someone just runs the command and get an error, our instructions are bad, so we should improve the experience

thanks for the suggestion!
