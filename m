From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Sun, 13 Aug 2023 18:09:15 +0000
Message-ID: <240498.rc1292834535@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1281610535@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1281610535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1292834535
X-GitHub-Login: ConnorBaker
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

d990c03ed934056291dc3d79d00eb52a2189968d
