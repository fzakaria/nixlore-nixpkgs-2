From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Tue, 05 Jul 2022 13:26:24 +0000
Message-ID: <172820.rc913796562@nixpkgs.nixlore.dev>
In-Reply-To: <172820.rc903764308@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev> <172820.rc903764308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#discussion_r913796562
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -171,6 +171,11 @@ let
>        mv etc/udev/hwdb.bin $out
>      '';
>  
> +  compressFirmware = if config.boot.kernelPackages.kernelAtLeast "5.3" then

Thanks! I was looking for an overlay fix and this works :+1:
