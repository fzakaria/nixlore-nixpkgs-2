From: "karolinschlegel" <karolinschlegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo: 15.20230317 -> 16.20230722
Date: Sat, 26 Aug 2023 08:25:28 +0000
Message-ID: <251412.rc1306375857@nixpkgs.nixlore.dev>
In-Reply-To: <251412.rc1306077706@nixpkgs.nixlore.dev>
References: <251412@nixpkgs.nixlore.dev> <251412.rc1306077706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251412#discussion_r1306375857
X-GitHub-Login: karolinschlegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
> @@ -112,11 +118,11 @@ in
>      services.postgresql = {
>        enable = true;
>  
> +      ensureDatabases = [ "odoo" ];
>        ensureUsers = [{
>          name = "odoo";
> -        ensurePermissions = { "DATABASE odoo" = "ALL PRIVILEGES"; };
> +        ensurePermissions."DATABASE odoo" = "ALL PRIVILEGES";

Thank you!
