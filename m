From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: 11.5 -> 11.6 and gcc11
Date: Wed, 20 Apr 2022 21:19:35 +0000
Message-ID: <169484.rc854563273@nixpkgs.nixlore.dev>
In-Reply-To: <169484.patch.92c049659a25@nixpkgs.nixlore.dev>
References: <169484@nixpkgs.nixlore.dev> <169484.patch.92c049659a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169484#discussion_r854563273
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/versions.toml b/pkgs/development/compilers/cudatoolkit/versions.toml
> @@ -44,13 +44,13 @@ gcc = "gcc9"
> [...]
> +gcc = "gcc10"
>  
>  ["11.5"]
>  version = "11.5.0"
>  url = "https://developer.download.nvidia.com/compute/cuda/11.5.0/local_installers/cuda_11.5.0_495.29.05_linux.run"
>  sha256 = "sha256-rgoWk9lJfPPYHmlIlD43lGNpANtxyY1Y7v2sr38aHkw="
> -gcc = "gcc11"
> +gcc = "gcc10" # cuda 11.5 has problems with glibc 2.4 -> keeping gcc10

Would you mind also adding a link to that NVIDIA forums discussion?
