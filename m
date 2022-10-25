From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: add qt6 build, move legacy qt5 build to prismlauncher-qt5
Date: Tue, 25 Oct 2022 20:22:49 +0000
Message-ID: <197150.rc1004930407@nixpkgs.nixlore.dev>
In-Reply-To: <197150.rc1002596929@nixpkgs.nixlore.dev>
References: <197150@nixpkgs.nixlore.dev> <197150.rc1002596929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197150#discussion_r1004930407
X-GitHub-Login: LunNova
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

@SuperSandro2000 any more input given these replies?
