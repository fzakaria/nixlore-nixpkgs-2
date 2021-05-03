From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 19:16:54 +0000
Message-ID: <120440.rc625308151@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619571093@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619571093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625308151
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -3,10 +3,30 @@
>  with lib;
>  
>  let
> -
>    cfg = config.services.radicale;
>  
> -  confFile = pkgs.writeText "radicale.conf" cfg.config;
> +  format = let

I extended `formats.ini` to support this with https://github.com/NixOS/nixpkgs/pull/121613
