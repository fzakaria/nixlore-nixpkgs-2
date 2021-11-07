From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Sun, 07 Nov 2021 21:10:06 +0000
Message-ID: <143654.rc744316757@nixpkgs.nixlore.dev>
In-Reply-To: <143654.patch.47e826ea805a@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.patch.47e826ea805a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r744316757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -99,7 +100,7 @@ let
>      URL=${src.meta.homepage}
>    '';
>  
> -  inherit (lib) optional optionals optionalString;
> +  inherit (lib) optional optionals optionalString versions;

It would be nicer to just use lib. instead of inheriting the used functions.
