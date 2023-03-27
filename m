From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Mon, 27 Mar 2023 09:56:26 +0000
Message-ID: <207194.rc1149075677@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148684950@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148684950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1149075677
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +          };
> +        automaticMigrations = mkEnableOption
> +          (lib.mdDoc "automatic migrations for database schema and data");
> +
> +        type = mkOption {
> +          type = types.enum [ "mysql" "pgsql" ];
> +          example = "pgsql";
> +          default = "mysql";

Not a good idea here, PGSQL is a second class citizen with Pixelfed, MySQL should be the default for optimal experience here (I'm on mobile, I will find the link later)
