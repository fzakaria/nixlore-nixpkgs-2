From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Fri, 30 Jun 2023 14:41:11 +0000
Message-ID: <220486.rc1247948041@nixpkgs.nixlore.dev>
In-Reply-To: <220486.patch.5bbd857794eb@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.patch.5bbd857794eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1247948041
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -348,9 +348,11 @@ with pkgs;
> [...]
>    };
>  
> +  blst = callPackage ../development/libraries/blst { };
> +
>    bodyclose = callPackage ../development/tools/bodyclose { };
>  
> -  bootstrap-studio = callPackage ../development/web/bootstrap-studio { };
> +  bootstrap-studio = callPackage ../development/web/bootstrap-studio {};

This is unrelated changes :-1:
