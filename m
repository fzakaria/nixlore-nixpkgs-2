From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Mon, 17 Jul 2023 21:49:59 +0000
Message-ID: <243687.rc1265937882@nixpkgs.nixlore.dev>
In-Reply-To: <243687.rc1265933191@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev> <243687.rc1265933191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#discussion_r1265937882
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -477,6 +478,22 @@ with prev;
> [...]
>    });
>  
> +  magick = prev.magick.overrideAttrs (oa: {
> +    buildInputs = oa.buildInputs ++ [
> +      imagemagick
> +    ];
> +
> +    # Fix MagickWand not being found in the pkg-config search path

Yeah I tried that earlier and it didn't work
