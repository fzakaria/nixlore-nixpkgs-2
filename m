From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/hadoop: Add HA services and HTTPFS
Date: Thu, 04 Nov 2021 05:52:25 +0000
Message-ID: <144239.rc742555670@nixpkgs.nixlore.dev>
In-Reply-To: <144239.rc742547643@nixpkgs.nixlore.dev>
References: <144239@nixpkgs.nixlore.dev> <144239.rc742547643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144239#discussion_r742555670
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/default.nix b/nixos/modules/services/cluster/hadoop/default.nix
> @@ -70,6 +70,17 @@ with lib;
> [...]
> +      default = { };
> +      type = types.attrsOf types.anything;
> +      example = literalExpression ''
> +        {
> +          "hadoop.http.max.threads" = 500;
> +        }
> +      '';
> +      description = "Hadoop httpfs-site.xml definition";

added
