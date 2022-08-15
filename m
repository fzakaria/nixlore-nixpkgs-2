From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Mon, 15 Aug 2022 14:01:40 +0000
Message-ID: <160086.rc945773117@nixpkgs.nixlore.dev>
In-Reply-To: <160086.rc945720146@nixpkgs.nixlore.dev>
References: <160086@nixpkgs.nixlore.dev> <160086.rc945720146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160086#discussion_r945773117
X-GitHub-Login: otavio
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

I followed the pattern of the module. Seems other file options also uses path.
