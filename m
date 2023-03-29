From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 29 Mar 2023 18:34:10 +0000
Message-ID: <222254.rc1152341296@nixpkgs.nixlore.dev>
In-Reply-To: <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1152341296
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36480,6 +36480,8 @@ with pkgs;
>  
>    gnome-connections = callPackage ../desktops/gnome/apps/gnome-connections { };
>  
> +  gnome-extensions-cli = callPackage ../desktops/gnome/misc/gnome-extensions-cli { };

You'll want `python3Packages.callPackage` here so that you get python packages from the same python package set in your derivation (as mentioned in the first review comment)
