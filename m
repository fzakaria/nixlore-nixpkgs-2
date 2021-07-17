From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eureka-editor: 1.21 -> 1.27b
Date: Sat, 17 Jul 2021 19:03:36 +0000
Message-ID: <130468.rc671732273@nixpkgs.nixlore.dev>
In-Reply-To: <130468.patch.79837c2a8e56@nixpkgs.nixlore.dev>
References: <130468@nixpkgs.nixlore.dev> <130468.patch.79837c2a8e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130468#discussion_r671732273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/eureka-editor/default.nix b/pkgs/applications/misc/eureka-editor/default.nix
> @@ -1,25 +1,22 @@
> [...]
>    };
>  
> -  buildInputs = [ fltk zlib xdg-utils libjpeg xorg.libXinerama libGL ];
> +  buildInputs = [ fltk zlib xdg-utils libjpeg xorg.libXinerama libGLU ];
>  
>    enableParallelBuilding = true;
>  
>    preBuild = ''

```suggestion
  postPatch = ''
```
