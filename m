From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] cachix-agent: add host
Date: Mon, 12 Sep 2022 14:03:07 +0000
Message-ID: <190846.rc968462544@nixpkgs.nixlore.dev>
In-Reply-To: <190846.rc967888370@nixpkgs.nixlore.dev>
References: <190846@nixpkgs.nixlore.dev> <190846.rc967888370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190846#discussion_r968462544
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
> @@ -29,6 +29,12 @@ in {
>        description = "Profile name, defaults to 'system' (NixOS).";
>      };
>  
> +    host = mkOption {
> +      type = types.str;
> +      default = null;
> +      description = lib.mdDoc "Cachix uri to use.";

This fails because it requires mdDoc for some reason :thinking:
