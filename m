From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocm-related: 5.3.1 -> 5.3.3 & misc changes
Date: Fri, 25 Nov 2022 10:09:01 +0000
Message-ID: <202373.rc1032223659@nixpkgs.nixlore.dev>
In-Reply-To: <202373.rc1032207500@nixpkgs.nixlore.dev>
References: <202373@nixpkgs.nixlore.dev> <202373.rc1032207500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202373#discussion_r1032223659
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, lib, buildPackages, fetchFromGitHub, callPackage, wrapCCWith, overrideCC }:
>  
>  let
> -  version = "5.3.1";
> +  version = "5.3.3";

Yes, this happens quite often with ROCm. All projects get a new tag for a minor version, but only some of them have actual changes.
