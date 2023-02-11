From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: fix Python shell
Date: Sat, 11 Feb 2023 20:24:14 +0000
Message-ID: <215163.rc1103691229@nixpkgs.nixlore.dev>
In-Reply-To: <215163.rc1103689309@nixpkgs.nixlore.dev>
References: <215163@nixpkgs.nixlore.dev> <215163.rc1103689309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215163#discussion_r1103691229
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32057,7 +32057,9 @@ with pkgs;
>  
>    pavucontrol = callPackage ../applications/audio/pavucontrol { };
>  
> -  paraview = libsForQt5.callPackage ../applications/graphics/paraview { };
> +  paraview = libsForQt5.callPackage ../applications/graphics/paraview {
> +    python3 = python39;

I'll try to update paraview to version 5.11 and check with python 3.10.
