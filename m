From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 20:49:28 +0000
Message-ID: <240498.rc1267292817@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266031135@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266031135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267292817
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +        store_path / "lib" / "pkgconfig",
> +        store_path / "share" / "pkgconfig",
> +        store_path / "lib" / "cmake",
> +        store_path / "share" / "aclocal",
> +    ]:
> +        if dir.exists():
> +            logging.debug(f"Found dev directory: {dir}")
> +            features.has_dev = True

https://github.com/ConnorBaker/cuda-redist-find-features/commit/9eebceb5427b7bfed6b362c43bf62253cfa8db9b
