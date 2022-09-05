From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput: Add tappingButtonMap option
Date: Mon, 05 Sep 2022 05:54:24 +0000
Message-ID: <189612.rc962502432@nixpkgs.nixlore.dev>
In-Reply-To: <189612.rc962329885@nixpkgs.nixlore.dev>
References: <189612@nixpkgs.nixlore.dev> <189612.rc962329885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189612#discussion_r962502432
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -156,6 +156,16 @@ let cfg = config.services.xserver.libinput;
> [...]
> +      tappingButtonMap = mkOption {
> +        type = types.nullOr (types.enum [ "lrm" "lmr" ]);
> +        default = null;
> +        description =
> +          ''
> +            Set   the   button   mapping   for   1/2/3-finger   taps  to  left/right/middle  or
> +            left/middle/right, respectively.
> +          '';

@SuperSandro2000 thank you for reviewing. I have committed your suggestion.

I also noticed that in the time the change had been sitting on my PC, everything else in the file had started using lib.mdDoc, so I have added that as well.
