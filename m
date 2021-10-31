From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Sun, 31 Oct 2021 20:17:04 +0000
Message-ID: <143967.rc739870930@nixpkgs.nixlore.dev>
In-Reply-To: <143967.patch.f506ecdca92d@nixpkgs.nixlore.dev>
References: <143967@nixpkgs.nixlore.dev> <143967.patch.f506ecdca92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967#discussion_r739870930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, static ? stdenv.hostPlatform.isStatic }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +, static ? stdenv.hostPlatform.isStatic
> +, cxxStandard ? null

```suggestion
, cxxStandard ? "17"
```
