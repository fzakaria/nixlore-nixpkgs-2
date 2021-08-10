From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Tue, 10 Aug 2021 16:55:52 +0000
Message-ID: <101454.c896149793@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#issuecomment-896149793
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to boot my Odroid HC4 with this PR, it works perfectly!

My Odroid HC4 is now running NixOS 21.05 using <https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix> and I removed Petitboot (instructions on https://www.armbian.com/odroid-hc4/).
