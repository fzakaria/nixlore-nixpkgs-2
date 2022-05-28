From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 22:21:38 +0000
Message-ID: <175128.rc884184474@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884184474
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
> +
> +## Creating bootable USB flash drive from Terminal on macOS {#sec-booting-from-usb-macos}
> +
> +Use the `dd` utility to write the image to the USB flash drive. Unmount the disk before.
> +
> +```ShellSession
> +diskutil unmountDisk diskX
> +sudo dd if=<path-to-image> of=/dev/rdiskX bs=1m

is `1m` right? the case may be important with this `dd`.

And shouldn't we recommend the same block size on all platforms?
