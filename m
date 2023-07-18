From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 20:49:58 +0000
Message-ID: <240498.rc1267293213@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266034266@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266034266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267293213
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +        logging.debug(f"Found static libraries: {_has_static_libraries}")
> +        features.has_static |= _has_static_libraries
> +
> +    # Check for sample output.
> +    # - samples
> +    if (store_path / "samples").exists():
> +        logging.debug("Found samples directory.")
> +        features.has_sample = True

https://github.com/ConnorBaker/cuda-redist-find-features/commit/9eebceb5427b7bfed6b362c43bf62253cfa8db9b
