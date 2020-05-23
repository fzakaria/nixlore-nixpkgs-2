From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sat, 23 May 2020 15:43:32 +0000
Message-ID: <88669.rc429556540@nixpkgs.nixlore.dev>
In-Reply-To: <88669.r417288035@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.r417288035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429556540
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/high-dpi.nix b/nixos/modules/hardware/video/high-dpi.nix
> @@ -0,0 +1,16 @@
> +{ lib, pkgs, config, ...}:
> +with lib;
> +
> +{
> +  options.hardware.video.high-dpi.enable = mkEnableOption "Font/DPI configuration optimized for High-DPI displays";

Maybe using the "HiDPI" term of art (i.e. `hardware.video.hidpi.enable`) will be more discoverable? I see it more often than "High-DPI" and e.g. ArchWiki [calls its page that](https://wiki.archlinux.org/index.php/HiDPI). Google result counts (which are kind of nonsense, but) are 592,000 for `"HiDPI"` vs. 570,000 for `"High DPI"`, so I guess it's marginal.
