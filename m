From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Fri, 10 Mar 2023 05:37:58 +0000
Message-ID: <219815.rc1131967192@nixpkgs.nixlore.dev>
In-Reply-To: <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1131967192
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  MMCV_WITH_OPS = 1;
> +  FORCE_CUDA = cudaSupport;
> +  TORCH_CUDA_ARCH_LIST = torch-cuda-arch-list;
> +  LDFLAGS = lib.optionalString cudaSupport "-L${cudatoolkit.lib}/lib";
> +
> +  meta = with lib; {
> +    description = "MMCV is a foundational library for computer vision research";

as per contribution guidelines, description should not start or contain name of the package
