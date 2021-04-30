From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 05:35:49 +0000
Message-ID: <111487.rc623622700@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc623352888@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc623352888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622700
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/clang/default.nix b/pkgs/development/compilers/llvm/8/clang/default.nix
> @@ -23,26 +24,30 @@ let
>        ++ lib.optional enableManpages python3.pkgs.sphinx
>        ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
>  
> -    buildInputs = [ libxml2 llvm lld ];
> +    buildInputs = [ libxml2 llvm.dev lld ];

See https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622409
