From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Wed, 17 Aug 2022 12:00:30 +0000
Message-ID: <160086.rc947843220@nixpkgs.nixlore.dev>
In-Reply-To: <160086.rc945720146@nixpkgs.nixlore.dev>
References: <160086@nixpkgs.nixlore.dev> <160086.rc945720146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160086#discussion_r947843220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -45,7 +45,7 @@ let
>  
>        privateKeyFile = mkOption {
>          example = "/private/wireguard_key";
> -        type = with types; nullOr str;
> +        type = with types; nullOr path;

Right, path is a special string, not the nix path.
