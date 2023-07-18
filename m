From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 22:09:31 +0000
Message-ID: <240498.rc1267347732@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266044269@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266044269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267347732
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/manifest.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/manifest.py
> @@ -0,0 +1,38 @@
> [...]
> +    sha256: str
> +    md5: str
> +    size: str
> +
> +
> +Package: TypeAlias = generic.Package[Release]
> +
> +URL_PREFIX = "https://developer.download.nvidia.com/compute/cuda/redist"

https://github.com/ConnorBaker/cuda-redist-find-features/commit/31ba5f591c8938995126cd27d5581b2c1fbf7234
