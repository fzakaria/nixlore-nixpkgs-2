From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Thu, 18 Nov 2021 14:56:24 +0000
Message-ID: <142772.rc752322675@nixpkgs.nixlore.dev>
In-Reply-To: <142772.rc752135916@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.rc752135916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r752322675
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> +{ cmake, cudatoolkit, fixDarwinDylibNames, fetchFromGitHub, gfortran, lib, llvmPackages, pythonPackages, stdenv, targetPlatform
> +, enableCfp ? true
> +, enableCuda ? builtins.elem targetPlatform.system cudatoolkit.meta.platforms

Is enableCuda good or is there another mechanism for packages to check whether the desire is to build with CUDA support?
