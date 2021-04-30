From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 05:35:08 +0000
Message-ID: <111487.rc623622456@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc623095005@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc623095005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622456
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-clang/default.nix b/pkgs/development/libraries/opencl-clang/default.nix
> @@ -80,7 +80,7 @@ let
>  
>        cmakeFlags = [
>          "-DPREFERRED_LLVM_VERSION=${getVersion llvm}"
> -        "-DOPENCL_HEADERS_DIR=${clang-unwrapped}/lib/clang/${getVersion clang-unwrapped}/include/"
> +        "-DOPENCL_HEADERS_DIR=${clang-unwrapped.lib}/lib/clang/${getVersion clang-unwrapped}/include/"

Done!
