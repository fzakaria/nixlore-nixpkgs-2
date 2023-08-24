From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 24 Aug 2023 13:45:45 +0000
Message-ID: <240498.rc1304353145@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1303646020@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1303646020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304353145
X-GitHub-Login: ConnorBaker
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

Fixed in the latest
