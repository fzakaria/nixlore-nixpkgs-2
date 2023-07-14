From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: add package and datadir options
Date: Fri, 14 Jul 2023 11:52:42 +0000
Message-ID: <215817.rc1263646889@nixpkgs.nixlore.dev>
In-Reply-To: <215817.patch.fed4f2534b56@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev> <215817.patch.fed4f2534b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817#discussion_r1263646889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -4,18 +4,32 @@ with lib;
> [...]
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.prowlarr;
> +        defaultText = literalExpression "pkgs.prowlarr";
> +        description = lib.mdDoc ''
> +          Prowlarr package to use.
> +        '';

This got already added in the meantime
