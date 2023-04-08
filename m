From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Sat, 08 Apr 2023 23:16:37 +0000
Message-ID: <219815.rc1161168673@nixpkgs.nixlore.dev>
In-Reply-To: <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1161168673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    export CC=${backendStdenv.cc}/bin/cc
> +    export CXX=${backendStdenv.cc}/bin/c++
> +    export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
> +    export FORCE_CUDA=1
> +  '';
> +
> +
> +  postPatch = ''

```suggestion
  '';

  postPatch = ''
```
