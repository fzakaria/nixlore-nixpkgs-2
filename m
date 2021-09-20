From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:14:35 +0000
Message-ID: <138479.rc711998252@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.71666e18f1af@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.71666e18f1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711998252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -44,6 +36,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DUSE_EXTERNAL_GTEST=ON"
> +    "-DRUN_NETWORK_DEPENDENT_TESTS=OFF"
>    ];
>  
>    doCheck = stdenv.is64bit;

Is this still true?
