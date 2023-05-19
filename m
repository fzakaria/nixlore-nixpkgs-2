From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa-demos: fix cross compilation, set strictDeps
Date: Fri, 19 May 2023 12:35:06 +0000
Message-ID: <231603.rc1198909549@nixpkgs.nixlore.dev>
In-Reply-To: <231603.patch.de91fb29211e@nixpkgs.nixlore.dev>
References: <231603@nixpkgs.nixlore.dev> <231603.patch.de91fb29211e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231603#discussion_r1198909549
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
> @@ -1,7 +1,24 @@
> [...]
> -, freeglut, glew, libGL, libGLU, libX11, libXext, mesa
> -, meson, ninja, pkg-config, wayland, wayland-protocols
> -, vulkan-loader, libxkbcommon, libdecor, glslang }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, freeglut
> +, glew

```suggestion
```
