From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Sat, 20 Nov 2021 05:21:25 +0000
Message-ID: <142826.rc753636249@nixpkgs.nixlore.dev>
In-Reply-To: <142826.rc753152009@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.rc753152009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r753636249
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8744,6 +8744,8 @@ in {
>  
>    sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
>  
> +  sqlalchemy_1_3 = callPackage ../development/python-modules/sqlalchemy/1.3.nix { };

Thanks, fixed and back to matching the other packages that require SQLAlchemy 1.3.
