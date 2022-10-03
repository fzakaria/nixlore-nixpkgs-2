From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Mon, 03 Oct 2022 20:02:55 +0000
Message-ID: <187507.rc986173012@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc985294009@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc985294009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r986173012
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -4,52 +4,114 @@ with lib;
>  
>  let
>    cfg = config.programs.steam;
> +  gsCfg = config.programs.gamescope;

done
