From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Sun, 26 Sep 2021 04:00:10 +0000
Message-ID: <138479.rc716135865@nixpkgs.nixlore.dev>
In-Reply-To: <138479.rc711998252@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.rc711998252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r716135865
X-GitHub-Login: dotlambda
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

`pkgsi686Linux.proj` builds just fine with tests enabled, so I set `doCheck = true`.
