From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 16 Mar 2021 14:42:11 +0000
Message-ID: <116501.rc595235468@nixpkgs.nixlore.dev>
In-Reply-To: <116501.rc594969072@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev> <116501.rc594969072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501#discussion_r595235468
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -11,29 +11,30 @@ let
> [...]
>  
> -  # squashfuse adapted to nix from cmake experession in "${appimagekit_src}/cmake/dependencies.cmake"
> +  # squashfuse adapted to nix from cmake experession in "${appimagekit_src}/lib/libappimage/cmake/dependencies.cmake"
>    appimagekit_squashfuse = squashfuse.overrideAttrs (attrs: rec {
> -    name = "squashfuse-${version}";
> -    version = "20161009";
> +    pname = "squashfuse";
> +    version = "2016-10-09";

Thanks :)
