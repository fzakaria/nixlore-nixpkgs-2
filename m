From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: add mullvad-exclude wrapper & systemPackage
Date: Tue, 15 Nov 2022 16:17:42 +0000
Message-ID: <201338.rc1022998086@nixpkgs.nixlore.dev>
In-Reply-To: <201338.patch.a8d3a5f83095@nixpkgs.nixlore.dev>
References: <201338@nixpkgs.nixlore.dev> <201338.patch.a8d3a5f83095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201338#discussion_r1022998086
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -14,6 +14,15 @@ with lib;
>        '';
>      };
>  
> +    enableExcludeWrapper = mkOption {
> +      type = types.bool;
> +      default = true;

IMVHO this should not default to true. But this isn't a blocker.
