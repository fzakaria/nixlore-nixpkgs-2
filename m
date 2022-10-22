From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: add qt6 build, move legacy qt5 build to prismlauncher-qt5
Date: Sat, 22 Oct 2022 23:15:56 +0000
Message-ID: <197150.rc1002596929@nixpkgs.nixlore.dev>
In-Reply-To: <197150.patch.2a4f267ce4f6@nixpkgs.nixlore.dev>
References: <197150@nixpkgs.nixlore.dev> <197150.patch.2a4f267ce4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197150#discussion_r1002596929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34254,7 +34254,9 @@ with pkgs;
>  
>    planetary_annihilation = callPackage ../games/planetaryannihilation { };
>  
> -  prismlauncher = libsForQt5.callPackage ../games/prismlauncher { };
> +  prismlauncher-qt5 = libsForQt5.callPackage ../games/prismlauncher { };

Why do we need that if the default version used by upstream is qt6?
