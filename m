From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clickhouse: add package option
Date: Sun, 21 Nov 2021 20:43:44 +0000
Message-ID: <137176.rc753851824@nixpkgs.nixlore.dev>
In-Reply-To: <137176.rc710673483@nixpkgs.nixlore.dev>
References: <137176@nixpkgs.nixlore.dev> <137176.rc710673483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137176#discussion_r753851824
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -13,6 +13,15 @@ with lib;
> [...]
>        enable = mkEnableOption "ClickHouse database server";
>  
> +      package = mkOption {
> +        default = pkgs.clickhouse;
> +        defaultText = "pkgs.clickhouse";
> +        type = types.package;
> +        description = ''
> +          ClickHouse package to use

Done.
