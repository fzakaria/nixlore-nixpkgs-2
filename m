From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.21 -> 0.3.24
Date: Fri, 29 Sep 2023 08:59:54 +0000
Message-ID: <255443.rc1341100052@nixpkgs.nixlore.dev>
In-Reply-To: <255443.rc1341072578@nixpkgs.nixlore.dev>
References: <255443@nixpkgs.nixlore.dev> <255443.rc1341072578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255443#discussion_r1341100052
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -141,15 +141,15 @@ let
> [...]
>      owner = "xianyi";
>      repo = "OpenBLAS";
>      rev = "v${version}";
> -    sha256 = "sha256-F6cXPqQai4kA5zrsa8E0Q7dD9zZHlwZ+B16EOGNXoXs=";
> +    sha256 = "sha256-IuXhrZRB3o7kbnivv/6En/aAeF2F18sQw9pKs1WEJc4=";
>    };
>  
>    patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [

I am not sure. The question is, if it still needed at all (see https://github.com/OpenMathLib/OpenBLAS/pull/3626#issuecomment-1735146632).
@wegank can you test it on LongArch64?
