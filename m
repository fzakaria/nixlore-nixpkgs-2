From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: add fonts.fontconfig.hinting.style option
Date: Sun, 26 Jun 2022 11:25:02 +0000
Message-ID: <179175.rc906798892@nixpkgs.nixlore.dev>
In-Reply-To: <179175.rc906798822@nixpkgs.nixlore.dev>
References: <179175@nixpkgs.nixlore.dev> <179175.rc906798822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179175#discussion_r906798892
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -65,7 +65,7 @@ let
>            ${fcBool cfg.hinting.autohint}
>          </edit>
>          <edit mode="append" name="hintstyle">
> -          <const>hintslight</const>
> +          <const>${cfg.hinting.style}</const>

For more:
https://wiki.archlinux.org/title/font_configuration#Hintstyle
https://www.freedesktop.org/software/fontconfig/fontconfig-user.html (search for hintstyle)
