From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 02:09:21 +0000
Message-ID: <170528.rc859312960@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859303570@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859303570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859312960
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -435,6 +412,31 @@ in {
> [...]
> +      ./rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
> +      ./rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
> +      ./rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch
> +      ./rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
> +      ./rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch
> +      ./rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch
> +      ./rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
> +    ];

ACK'd removed from this series.
