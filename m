From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Mon, 11 Apr 2022 22:54:47 +0000
Message-ID: <142772.rc847802866@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r847802866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,59 @@
> +{ cmake, cudatoolkit, fetchFromGitHub, gfortran, lib, llvmPackages, pythonPackages, stdenv, targetPlatform
> +, enableCfp ? true
> +, enableCuda ? false
> +, enableExamples ? true
> +, enableFortran ? builtins.elem targetPlatform.system gfortran.meta.platforms
> +, enableOpenMP ? true
> +, enablePython ? true
> +, enableUtilities ? true }:

Lets be honest to ourselves: which of these flags do we actually need and which are just added for completion and which combination of flags does definitely not work.
