From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 04:52:20 +0000
Message-ID: <178397.rc904516889@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904422754@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904422754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904516889
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/generic.nix b/pkgs/development/libraries/science/math/tensorrt/generic.nix
> @@ -25,16 +26,14 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = [
>      cudatoolkit.cc.cc.lib # libstdc++
> -  ];
> -
> -  propagatedBuildInputs = [
>      cudatoolkit
> -    cudaPackages.cudnn
> +    cudnn

If I understood @SomeoneSerge's feedback on my earlier commits correctly, this is the convention that CUDA packages should follow.
