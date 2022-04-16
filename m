From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kotatogram-desktop: update tg_owt, fix build on Darwin & screensharing on Wayland
Date: Sat, 16 Apr 2022 01:30:24 +0000
Message-ID: <168746.rc851570041@nixpkgs.nixlore.dev>
In-Reply-To: <168746.rc851511605@nixpkgs.nixlore.dev>
References: <168746@nixpkgs.nixlore.dev> <168746.rc851511605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168746#discussion_r851570041
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27082,13 +27082,13 @@ with pkgs;
>  
>      # C++20 is required, darwin has Clang 7 by default, aarch64 has gcc 9 by default
>      stdenv = if stdenv.isDarwin
> -      then llvmPackages_12.libcxxStdenv
> +      then clang12Stdenv

It's the same env, just is looks nicer with gcc10Stdenv
