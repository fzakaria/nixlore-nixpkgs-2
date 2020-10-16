From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] trigger: 0.6.6 -> 0.6.6.1
Date: Fri, 16 Oct 2020 07:03:09 +0000
Message-ID: <100492.rc506104685@nixpkgs.nixlore.dev>
In-Reply-To: <100492.patch.c649259dce99@nixpkgs.nixlore.dev>
References: <100492@nixpkgs.nixlore.dev> <100492.patch.c649259dce99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100492#discussion_r506104685
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/trigger/default.nix b/pkgs/games/trigger/default.nix
> @@ -1,20 +1,23 @@
> -{ fetchurl, stdenv, runtimeShell
> -, SDL2, freealut, SDL2_image, openal, physfs, zlib, libGLU, libGL, glew }:
> +{ fetchurl, stdenv, runtimeShell, SDL2, freealut, SDL2_image, openal, physfs
> +, zlib, libGLU, libGL, glew, tinyxml-2 }:
>  
>  stdenv.mkDerivation rec {
> -  name = "trigger-rally-0.6.6";
> +  name = "trigger-rally-0.6.6.1";

```suggestion
  pname = "trigger-rally";
  version = "0.6.6.1";
```
