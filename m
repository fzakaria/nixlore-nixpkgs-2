From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Sun, 11 Oct 2020 14:34:14 +0000
Message-ID: <97883.rc502923413@nixpkgs.nixlore.dev>
In-Reply-To: <97883.patch.c673c5ea981d@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.patch.c673c5ea981d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r502923413
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
> @@ -18,7 +18,7 @@
>    # - ttyS0: for Tegra (Jetson TX1)
>    # - ttyAMA0: for QEMU's -machine virt
>    # Also increase the amount of CMA to ensure the virtual console on the RPi3 works.

This comment about CMA is no longer needed.
