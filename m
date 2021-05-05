From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:33:36 +0000
Message-ID: <121780.rc626486577@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626486577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -266,5 +266,5 @@ in
>        } // mapAttrs' appConfigToINICompatible cfg.appConfig);
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ worldofpeace ];
> +  meta.maintainers = with lib.maintainers; [ ];

These services should probably get maintainers from the package.
