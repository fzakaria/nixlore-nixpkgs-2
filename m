From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 24 Aug 2023 13:42:28 +0000
Message-ID: <240498.rc1304347476@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1303646020@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1303646020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304347476
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,65 @@ for your specific card(s).
> [...]
> +
> +4. Include the path to the new manifest in `pkgs/development/compilers/cudatoolkit/redist/extension.nix`.
> +
> +### Updating the CUDA Toolkit {#updating-the-cuda-toolkit}
> +
> +> **WARNING**
> +>
> +> While the CUDA Toolkit is still available in Nixpkgs, it is not recommended for use and should be considered deprecated.

> I thought they were something else entirely: individually packaged and usable CUDA libraries

Idk, it's a mess, let's just mimic nvidia when we have to use some names, and let's also keep the number of names to a minimum xD

- https://docs.nvidia.com/cuda/cuda-installation-guide-linux/#parsing-redistrib-json
- The link named "CUDA Toolkit" from the table referenced above leads to: https://developer.download.nvidia.com/compute/cuda/redist/
