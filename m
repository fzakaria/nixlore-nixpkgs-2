From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 00:40:34 +0000
Message-ID: <178397.rc904422633@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904422633
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -33,20 +33,15 @@ buildPythonPackage rec {
> [...]
> -  ];
> -
> -  propagatedBuildInputs = [
> -    cudatoolkit
> +  buildInputs = [
> +    cudaPackages.cudatoolkit
>      cudaPackages.cudnn
>      cudaPackages.tensorrt

What's the difference between `cudaPackages.tensorrt` and the `tensorrt` in `pkgs/development/libraries/science/math/tensorrt/default.nix`?
