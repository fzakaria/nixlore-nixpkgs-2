From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn: version bumps; remove patch from name
Date: Wed, 24 May 2023 17:58:36 +0000
Message-ID: <233851.rc1204579704@nixpkgs.nixlore.dev>
In-Reply-To: <233851.patch.9d7f13350d17@nixpkgs.nixlore.dev>
References: <233851@nixpkgs.nixlore.dev> <233851.patch.9d7f13350d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233851#discussion_r1204579704
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/releases.nix b/pkgs/development/libraries/science/math/cudnn/releases.nix
> @@ -155,17 +155,31 @@
> [...]
>    {
> -    version = "8.8.0.121";
> +    version = "8.8.1.3";
>      minCudaVersion = "12.0";
>      maxCudaVersion = "12.0";
> -    url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-8.8.0.121_cuda12-archive.tar.xz";
> -    hash = "sha256-oHkrZmyq9ZOp3UEwl5V4/Tp4Iw9EB2RcKVcA7456qvI=";
> +    url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-8.8.1.3_cuda12-archive.tar.xz";

While you're in the area, do you think it would be a good idea to abstract this url to a function, like I did in the TensorRT code here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/tensorrt/extension.nix#L34
