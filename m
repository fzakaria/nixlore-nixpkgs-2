From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Wed, 06 Apr 2022 06:32:54 +0000
Message-ID: <167016.rc843514231@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc843186067@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc843186067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843514231
X-GitHub-Login: FRidh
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

Correct, those files don't exist.
