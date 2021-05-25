From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Small option type adjustments
Date: Tue, 25 May 2021 17:37:21 +0000
Message-ID: <124404.rc639022134@nixpkgs.nixlore.dev>
In-Reply-To: <124404.patch.137924cc96b5@nixpkgs.nixlore.dev>
References: <124404@nixpkgs.nixlore.dev> <124404.patch.137924cc96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124404#discussion_r639022134
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -119,7 +119,7 @@ in
>        };
>  
>        dataDir = mkOption {
> -        type        = types.str;
> +        type        = types.path;

I don't think this is right, a path willbe copied to the nix store, this should be a string.
