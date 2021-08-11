From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: use shipped Makefile instead of custom buildPhase
Date: Wed, 11 Aug 2021 14:41:32 +0000
Message-ID: <128527.rc686899166@nixpkgs.nixlore.dev>
In-Reply-To: <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
References: <128527@nixpkgs.nixlore.dev> <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128527#discussion_r686899166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, upx ? null }:
> +{ lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, makeWrapper, upx ? null }:
>  
>  assert stdenv.hostPlatform.isUnix -> upx != null;

```suggestion
{ lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, makeWrapper, upx }:
```
