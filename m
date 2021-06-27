From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-move-transition: 2.3.0 -> 2.4.3
Date: Sun, 27 Jun 2021 15:40:03 +0000
Message-ID: <128270.rc659339618@nixpkgs.nixlore.dev>
In-Reply-To: <128270.patch.8049e17bcffe@nixpkgs.nixlore.dev>
References: <128270@nixpkgs.nixlore.dev> <128270.patch.8049e17bcffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128270#discussion_r659339618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
> @@ -30,9 +30,10 @@ stdenv.mkDerivation rec {
>      cp ${obs-studio.src}/cmake/external/FindLibobs.cmake FindLibobs.cmake
>    '';
>  
> -  patches = [ ./rename-obs-move-transition-cmake.patch ];
> +  patches = [ ./0001-Use-FindLibobs.cmake.patch ];
>  
>    postPatch = ''
> +    cat CMakeLists.txt

```suggestion
```
