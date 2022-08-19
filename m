From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 18:02:22 +0000
Message-ID: <187065.rc950445194@nixpkgs.nixlore.dev>
In-Reply-To: <187065.patch.e1a705d11131@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev> <187065.patch.e1a705d11131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#discussion_r950445194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,15 +1,17 @@
>  { lib, stdenv, fetchFromGitHub, llvmPackages, ncurses, cmake, libxml2
> -, symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false }:
> +, symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false
> +, libobjc

```suggestion
, libobjc, Cocoa, Foundation
```
