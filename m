From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hedgedoc: update features note with hedgedoc
Date: Tue, 01 Nov 2022 22:46:37 +0000
Message-ID: <199053.rc1010970545@nixpkgs.nixlore.dev>
In-Reply-To: <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev> <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053#discussion_r1010970545
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -299,7 +299,8 @@ in
>        };
>        docsPath = mkOption {
>          type = types.nullOr types.str;
> -        default = "./public/docs";
> +        default = "${cfg.package}/public/docs";
> +        defaultText = "$''{cfg.package}/public/docs";

Nice ! I've learned something :)

There are also those keys missing:
- `defaultNotePath`
- `indexPath`
- `hackmdPath`
