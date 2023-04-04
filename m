From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Tue, 04 Apr 2023 14:19:16 +0000
Message-ID: <207194.rc1157331091@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148684842@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148684842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1157331091
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +
> +      database = {
> +        createLocally = mkEnableOption
> +          (lib.mdDoc "a local database using UNIX socket authentication") // {
> +            default = true;
> +          };
> +        automaticMigrations = mkEnableOption
> +          (lib.mdDoc "automatic migrations for database schema and data");

I can turn it to on by default but I don't agree that other services are good examples of this behavior.
