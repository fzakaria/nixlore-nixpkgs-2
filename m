From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sun, 02 Apr 2023 10:10:03 +0000
Message-ID: <221775.rc1155280751@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805620@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1155280751
X-GitHub-Login: illustris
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

Is there any RFC, or mention of this decision for a treewide style change anywhere?
