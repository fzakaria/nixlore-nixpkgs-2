From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Wed, 14 Sep 2022 23:55:25 +0000
Message-ID: <189176.rc971395021@nixpkgs.nixlore.dev>
In-Reply-To: <189176.rc968953489@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.rc968953489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r971395021
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -118,23 +118,52 @@ let
> [...]
> +          differently.
> +        '';
> +      };
> +
> +      mtu = mkOption {
> +        default = null;
> +        type = with types; nullOr int;
> +        example = "1280";

the formatting commit changes documentation of already existing options. if it does not belong here, I can just drop it.
