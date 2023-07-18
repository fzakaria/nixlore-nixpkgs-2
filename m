From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:31:20 +0000
Message-ID: <240498.rc1266044269@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266044269
X-GitHub-Login: samuela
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

AFAICT this is only referenced once, might as well move it there
