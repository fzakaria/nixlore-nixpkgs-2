From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Thu, 01 Dec 2022 15:51:19 +0000
Message-ID: <203938.rc1037284793@nixpkgs.nixlore.dev>
In-Reply-To: <203938.patch.571780384a43@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.patch.571780384a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1037284793
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -427,70 +412,68 @@ in
> [...]
> +        SystemCallArchitectures = "native";
> +        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
> +      };
>      };
>    };
> 
> -  meta.maintainers = with maintainers; [ kradalby ];
> +  meta.maintainers = with maintainers; [kradalby];

spaces should remain. Same in other places

`nixpkgs-fmt`
