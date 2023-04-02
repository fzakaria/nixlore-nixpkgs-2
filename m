From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sun, 02 Apr 2023 00:03:03 +0000
Message-ID: <221775.rc1155215298@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805620@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1155215298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -8,8 +8,14 @@
> [...]
> +, python
> +, ocl-icd
> +, opencl-headers
> +, boost
> +, gpuSupport ? true
>  }:
>  
> +with lib;

Please do not add new with's over the entire file as we are actively removing them from ``pkgs/``.
