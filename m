From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srb2,srb2kart: init
Date: Wed, 25 May 2022 14:24:10 +0000
Message-ID: <170295.rc881720106@nixpkgs.nixlore.dev>
In-Reply-To: <170295.rc868414058@nixpkgs.nixlore.dev>
References: <170295@nixpkgs.nixlore.dev> <170295.rc868414058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170295#discussion_r881720106
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    stripRoot = false;
> +    extraPostFetch = ''
> +      rm $out/*.dll $out/*.exe $out/*.bat
> +    '';
> +  };
> +
> +  description = "A kart racing mod based on the 3D Sonic the Hedgehog fangame Sonic Robo Blast 2";
> +  desktopItem = makeDesktopItem {

Done
