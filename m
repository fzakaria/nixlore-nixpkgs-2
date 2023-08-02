From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 02 Aug 2023 08:58:23 +0000
Message-ID: <240498.rc1281610535@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1281610535
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,52 @@ for your specific card(s).
> [...]
> +
> +   ```bash
> +   nix store prefetch-file --hash-type sha256 <link>
> +   ```
> +
> +4. Update `pkgs/development/compilers/cudatoolkit/versions.toml` to include the release.
> +
> +For CUDA redistributables:

Sounds as if "cuda redistributables" are opposed to "cudatoolkit" from the previous paragraph. I'd move this paragraph up and start it with "the preferred way to package a new cudatoolkit release in nixpkgs is from the 'redistributable' components published at..."
