From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: add qt6 build, move legacy qt5 build to prismlauncher-qt5
Date: Sat, 22 Oct 2022 23:33:42 +0000
Message-ID: <197150.rc1002599427@nixpkgs.nixlore.dev>
In-Reply-To: <197150.rc1002596929@nixpkgs.nixlore.dev>
References: <197150@nixpkgs.nixlore.dev> <197150.rc1002596929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197150#discussion_r1002599427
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

At least for now it's useful if we get any bug reports to be able to confirm easily if it applies on the qt5 version too.

Personally I'm not the most sure about the quality of the qt6 packaging (this is probably because I worked on it lol) so maybe that's just a lack of confidence about my own contributions!

Happy to remove it or keep it, whatever the consensus is.
