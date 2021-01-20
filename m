From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: Enable on platforms.all
Date: Wed, 20 Jan 2021 09:07:56 +0000
Message-ID: <110106.rc560795911@nixpkgs.nixlore.dev>
In-Reply-To: <110106.patch.989bb19234f2@nixpkgs.nixlore.dev>
References: <110106@nixpkgs.nixlore.dev> <110106.patch.989bb19234f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110106#discussion_r560795911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -49,7 +49,7 @@ llvmPackages.stdenv.mkDerivation rec {
>      description = "C++ based language for image processing and computational photography";
>      homepage = "https://halide-lang.org";
>      license = licenses.mit;
> -    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];

We could probably just set platforms to all, right?
