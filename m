From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 12:29:27 +0000
Message-ID: <107957.rc550178562@nixpkgs.nixlore.dev>
In-Reply-To: <107957.patch.a5fb565bf50b@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev> <107957.patch.a5fb565bf50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#discussion_r550178562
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

Why change the old default?

But if we do need to change it anyway, I think this may needs some documentation in the changelog for the next release :thinking: ?
