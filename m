From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Wed, 03 Aug 2022 20:56:42 +0000
Message-ID: <185039.rc937131619@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc937085540@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc937085540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937131619
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,249 @@
> [...]
> +    postgresqlExtraPlugins = mkOption {
> +      type = types.listOf types.path;
> +      default = [ ];
> +      example = literalExpression "with pkgs.postgresql_11.pkgs; [ postgis pg_repack ]";
> +      description = ''
> +        List of PostgreSQL plugins. PostgreSQL version for each plugin should
> +        match version for <literal>services.postgresql.package</literal> value.
> +      '';

Will do.
