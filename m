From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 13:16:55 +0000
Message-ID: <107957.rc550191798@nixpkgs.nixlore.dev>
In-Reply-To: <107957.rc550178562@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev> <107957.rc550178562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#discussion_r550191798
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -63,13 +63,16 @@ in {
>        };
>  
>        dates = mkOption {
> -        default = "04:40";
>          type = types.str;
> +        default = "daily";

I thought just setting `persistent = true` fixed this issue. Does it not?
