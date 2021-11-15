From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Mon, 15 Nov 2021 04:18:20 +0000
Message-ID: <143820.rc748994622@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r748994622
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -25,7 +23,7 @@ else
>    throw "Unsupported architecture";
>  
>  buildStdenv = if stdenv.isDarwin then
> -  overrideCC clangStdenv [ clang_9 llvmPackages_9.llvm llvmPackages_9.lld ]

Did this slip in by mistake?
