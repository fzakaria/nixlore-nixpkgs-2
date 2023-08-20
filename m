From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Woodpecker improvements
Date: Sun, 20 Aug 2023 20:16:53 +0000
Message-ID: <249964.rc1299429784@nixpkgs.nixlore.dev>
In-Reply-To: <249964.patch.200c3bad4254@nixpkgs.nixlore.dev>
References: <249964@nixpkgs.nixlore.dev> <249964.patch.200c3bad4254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249964#discussion_r1299429784
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
> @@ -35,6 +35,16 @@ let
>          '';
>        };
>  
> +      path = lib.mkOption {

I forgot the part that uses the option when `git add --patch`ing.
