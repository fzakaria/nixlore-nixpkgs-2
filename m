From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 00:40:58 +0000
Message-ID: <178397.rc904422754@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.c8fba8254a5f@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.c8fba8254a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904422754
X-GitHub-Login: samuela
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

Is there a reason not to use the cudaPackages version?
