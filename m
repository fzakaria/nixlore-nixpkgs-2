From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eureka-editor: 1.21 -> 1.27b
Date: Fri, 11 Feb 2022 18:19:05 +0000
Message-ID: <130468.rc804899569@nixpkgs.nixlore.dev>
In-Reply-To: <130468.rc671732315@nixpkgs.nixlore.dev>
References: <130468@nixpkgs.nixlore.dev> <130468.rc671732315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130468#discussion_r804899569
X-GitHub-Login: c0bw3b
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

```session
nix-repl> lib.versions.majorMinor "1.27b"
"1.27"
```
