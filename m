From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Sun, 24 Oct 2021 23:20:58 +0000
Message-ID: <142772.rc735185777@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r735185777
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> +{ cmake, cudatoolkit, fixDarwinDylibNames, fetchFromGitHub, gfortran, lib, llvmPackages, pythonPackages, stdenv, targetPlatform
> +, enableCfp ? true
> +, enableCuda ? builtins.elem targetPlatform.system cudatoolkit.meta.platforms
> +, enableExamples ? true
> +, enableFortran ? builtins.elem targetPlatform.system gfortran.meta.platforms
> +, enableOpenMp ? true

```suggestion
, enableOpenMP ? true
```

Using the same name of OpenMP reduces the mental load.
