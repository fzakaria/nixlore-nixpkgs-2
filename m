From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Fri, 19 Nov 2021 12:29:30 +0000
Message-ID: <142826.rc753152009@nixpkgs.nixlore.dev>
In-Reply-To: <142826@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r753152009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8744,6 +8744,8 @@ in {
>  
>    sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
>  
> +  sqlalchemy_1_3 = callPackage ../development/python-modules/sqlalchemy/1.3.nix { };

This is not allowed. Please move this into grab-site.
