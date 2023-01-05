From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM 10,11,12,13,14: add enableZ3 argument
Date: Thu, 05 Jan 2023 14:15:53 +0000
Message-ID: <163314.rc1062519660@nixpkgs.nixlore.dev>
In-Reply-To: <163314.patch.30d8683f6ac9@nixpkgs.nixlore.dev>
References: <163314@nixpkgs.nixlore.dev> <163314.patch.30d8683f6ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163314#discussion_r1062519660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -21,6 +22,7 @@
>    || stdenv.isAarch32 # broken for the armv7l builder
>  )
>  , enablePolly ? true
> +, enableZ3 ? false # TODO: if enabled, this flag is not safe to use when cross-compiling

This should be asserted
