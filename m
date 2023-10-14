From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microbin: add service
Date: Sat, 14 Oct 2023 20:39:16 +0000
Message-ID: <251996.rc1359639210@nixpkgs.nixlore.dev>
In-Reply-To: <251996.rc1359507413@nixpkgs.nixlore.dev>
References: <251996@nixpkgs.nixlore.dev> <251996.rc1359507413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251996#discussion_r1359639210
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/microbin.nix b/nixos/modules/services/web-apps/microbin.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    passwordFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      example = "/run/secrets/microbin.env";
> +      description = lib.mdDoc ''
> +        Additional environment variables containing credentials.
> +        Possible secret variables are

Please check if the new wording is better
