From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 06 Apr 2021 00:15:34 +0000
Message-ID: <116501.rc607405937@nixpkgs.nixlore.dev>
In-Reply-To: <116501.patch.8344282cc85a@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev> <116501.patch.8344282cc85a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501#discussion_r607405937
X-GitHub-Login: SuperSandro2000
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

```suggestion
    version = "unstable-2016-10-09";
```
