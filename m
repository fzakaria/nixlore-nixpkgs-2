From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 19:27:34 +0000
Message-ID: <167016.rc843186067@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843186067
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/extension.nix b/pkgs/development/compilers/cudatoolkit/redist/extension.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ### Cuda Toolkit Redist
> +
> +  # Manifest files for redist cudatoolkit. These can be found at
> +  # https://developer.download.nvidia.com/compute/cuda/redist/
> +  cudaToolkitRedistManifests = {
> +    "11.4" = ./manifests/redistrib_11.4.4.json;
> +    "11.5" = ./manifests/redistrib_11.5.2.json;
> +    "11.6" = ./manifests/redistrib_11.6.2.json;

IIUC we're not supporting redist packages for CUDA versions 11.0-11.3?
