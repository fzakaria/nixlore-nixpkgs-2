From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 16 Aug 2023 17:40:53 +0000
Message-ID: <240498.rc1296239658@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1281621946@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1281621946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1296239658
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,52 @@ for your specific card(s).
> [...]
> +For CUDA redistributables:
> +
> +1. Go to NVIDIA's index of CUDA redistributables: <https://developer.download.nvidia.com/compute/cuda/redist/>
> +2. Copy the `redistrib_*.json` corresponding to the release to `pkgs/development/compilers/cudatoolkit/redist/manifests`.
> +3. Generate the `redistrib_features_*.json` file by running:
> +
> +    ```bash
> +    nix run github:ConnorBaker/cuda-redist-find-features -- <path to manifest>

No, definitely not a blocker
