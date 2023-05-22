From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: make --use-substitutes/-s/--substitute-on-destination work with flakes
Date: Mon, 22 May 2023 19:58:09 +0000
Message-ID: <232459.rc1200987852@nixpkgs.nixlore.dev>
In-Reply-To: <232459.rc1197138038@nixpkgs.nixlore.dev>
References: <232459@nixpkgs.nixlore.dev> <232459.rc1197138038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232459#discussion_r1200987852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -76,6 +77,7 @@ while [ "$#" -gt 0 ]; do
>          ;;
>        --use-substitutes|-s)
>          copyClosureFlags+=("$i")
> +        copyFlags+=("-s")

Then I am actually not sure which variant is better.
