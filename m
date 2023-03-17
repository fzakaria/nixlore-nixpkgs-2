From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Fri, 17 Mar 2023 07:40:19 +0000
Message-ID: <219815.rc1139881430@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1139622264@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1139622264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1139881430
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytest
> +, pythonOlder
> +, cudaSupport ? false
> +, cudatoolkit
> +, torchCudaArchList ? "Kepler"

I will try to use torch/default.nix as an example
