From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Sat, 07 May 2022 16:55:02 +0000
Message-ID: <171418.rc867372459@nixpkgs.nixlore.dev>
In-Reply-To: <171418.patch.b7b9b73760c4@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.patch.b7b9b73760c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r867372459
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/libcxxabi/default.nix b/pkgs/development/compilers/llvm/14/libcxxabi/default.nix
> @@ -2,9 +2,17 @@
>  , monorepoSrc, runCommand
>  , cxx-headers, libunwind, version
>  , enableShared ? !stdenv.hostPlatform.isStatic
> -}:
> +}: let

Nit I would do
```suggestion
}:

let
```
Using more lines but touching fiewer is good to avoid conflicts down the road.
