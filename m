From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 02 Aug 2023 08:54:24 +0000
Message-ID: <240498.rc1281605410@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1281605410
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,52 @@ for your specific card(s).
> [...]
> +
> +## Adding a new CUDA release (#adding-a-new-cuda-release)
> +
> +> **WARNING**
> +>
> +> This section of the docs is still very much in progress. Apologies.
> +
> +For the CUDA Toolkit:

I'd move this subsection to after redist and rename it into something literally repulsive, like "to update the deprecated runfile-based cudatoolkit installation"
