From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Thu, 06 Jul 2023 20:40:39 +0000
Message-ID: <238378.rc1254896681@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1254896681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40805,4 +40805,16 @@ with pkgs;
> [...]
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  libvoikko = callPackage ../development/libraries/libvoikko { };
> +
> +  hfst = callPackage ../development/libraries/hfst { };
> +
> +  hfst-python = python3Packages.callPackage ../development/libraries/hfst/hfst-python.nix { };

This should go under development/python-modules and python-packages
