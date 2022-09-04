From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Sun, 04 Sep 2022 17:25:43 +0000
Message-ID: <188575.rc962345448@nixpkgs.nixlore.dev>
In-Reply-To: <188575.rc960636340@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.rc960636340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r962345448
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -72,16 +72,9 @@ let
> [...]
> -      };
> -    });
> -  });
> +  # keep the scope, as it is used throughout the derivation and tests
> +  # this also makes potential future overrides easier
> +  pythonPackages = python3.pkgs;
>  
>  in

@alyssais awesome, thanks for the detailed explanation! 
I updated the PR accordingly. :+1:
