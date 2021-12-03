From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: update deprecated setting
Date: Fri, 03 Dec 2021 17:44:33 +0000
Message-ID: <148389.rc762130633@nixpkgs.nixlore.dev>
In-Reply-To: <148389.rc761912297@nixpkgs.nixlore.dev>
References: <148389@nixpkgs.nixlore.dev> <148389.rc761912297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148389#discussion_r762130633
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -232,26 +237,24 @@ in
> [...]
> +            User = if cfg.dropPrivileges then "consul" else null;
> +            Restart = "on-failure";
> +          };
>          };
> -      };
> -    })
> -
> -  ]);

I see.
