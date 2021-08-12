From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Thu, 12 Aug 2021 09:42:51 +0000
Message-ID: <131564.rc687556512@nixpkgs.nixlore.dev>
In-Reply-To: <131564.patch.2b5ccab7d8e3@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.patch.2b5ccab7d8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r687556512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/1.11.x.nix b/pkgs/development/libraries/ogre/1.11.x.nix
> @@ -0,0 +1,45 @@
> [...]
> +, cmake, libGLU, libGL
> +, freetype, freeimage, zziplib, xorgproto, libXrandr
> +, libXaw, freeglut, libXt, libpng, boost, ois
> +, libX11, libXmu, libSM, pkg-config
> +, libXxf86vm, libICE
> +, libXrender
> +, withNvidiaCg ? false, nvidia_cg_toolkit
> +, withSamples ? false }:

```suggestion
, withSamples ? false
}:
```
