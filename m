From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Wed, 23 Nov 2022 09:30:45 +0000
Message-ID: <117126.rc1030206867@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc872349615@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc872349615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1030206867
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -330,7 +337,7 @@ in {
>  
>          passwordFile = lib.mkOption {
>            type = lib.types.nullOr lib.types.path;
> -          default = "/var/lib/mastodon/secrets/db-password";
> +          default = null;

Changed `example`.
