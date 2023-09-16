From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 19:54:53 +0000
Message-ID: <253711.rc1328003156@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1328003156
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6297,7 +6297,7 @@ self: super: with self; {
>  
>    lzallright = callPackage ../development/python-modules/lzallright { };
>  
> -  lzmaffi = callPackage ../development/python-modules/lzmaffi { };
> +  lzmaffi = callPackage ../development/python-modules/lzmaffi { inherit (pkgs) xz; };

This change seems to part of the wrong commit? Should it be in `python3Packages.lzmaffi: init at ...` ?
