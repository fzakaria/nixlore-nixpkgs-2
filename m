From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eureka-editor: 1.21 -> 1.27b
Date: Sat, 17 Jul 2021 19:04:12 +0000
Message-ID: <130468.rc671732315@nixpkgs.nixlore.dev>
In-Reply-To: <130468.patch.79837c2a8e56@nixpkgs.nixlore.dev>
References: <130468@nixpkgs.nixlore.dev> <130468.patch.79837c2a8e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130468#discussion_r671732315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/eureka-editor/default.nix b/pkgs/applications/misc/eureka-editor/default.nix
> @@ -1,25 +1,22 @@
> [...]
> +{ lib, stdenv, fetchzip, fltk, zlib, xdg-utils, xorg, libjpeg, libGLU }:
>  
>  stdenv.mkDerivation rec {
>    pname = "eureka-editor";
> -  version = "1.21";
> -  shortver = "121";
> +  version = "1.27b";
> +  majorVersion = "1.27";

```suggestion
  version = "${majorVersion}b";
  majorVersion = "1.27";
```
just to make sure not one is stale for some reason.
