From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 02 May 2023 22:54:34 +0000
Message-ID: <224927.rc1183117643@nixpkgs.nixlore.dev>
In-Reply-To: <224927.rc1183065016@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev> <224927.rc1183065016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1183117643
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
> @@ -1,14 +1,16 @@
> [...]
>  , pkg-config
>  , sha256
> +, glfw3
> +, freeimage
>  }:
>  
> -stdenv.mkDerivation rec {
> +gcc11Stdenv.mkDerivation rec {

are you asking me to change from `gcc11Stdenv` to `cudaPackages.backendStdenv`?
