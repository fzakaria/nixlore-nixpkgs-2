From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hedgedoc: update features note with hedgedoc
Date: Fri, 04 Nov 2022 16:26:40 +0000
Message-ID: <199053.rc1014235188@nixpkgs.nixlore.dev>
In-Reply-To: <199053.rc1014158542@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev> <199053.rc1014158542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053#discussion_r1014235188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -291,58 +291,62 @@ in
>        };
>        defaultNotePath = mkOption {
>          type = types.nullOr types.str;
> -        default = "./public/default.md";
> +        default = "${cfg.package}/public/default.md";
> +        defaultText = "$''{cfg.package}/public/default.md";

Lets take the second with the escaped ``\"`` because ``''"''`` is a bit ugly.
