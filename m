From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Thu, 21 Jan 2021 07:51:15 +0000
Message-ID: <109711.rc561663382@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc561594717@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc561594717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r561663382
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,352 @@
> [...]
> +      ensureUsers = [
> +        { name = db.user;
> +          ensurePermissions = { "${db.name}.*" = "ALL PRIVILEGES"; };
> +        }
> +      ];
> +    };
> +
> +    services.phpfpm.pools."bookstack" = {

Correct, thanks!
