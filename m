From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Tue, 21 Jun 2022 09:49:49 +0000
Message-ID: <178397.rc902407638@nixpkgs.nixlore.dev>
In-Reply-To: <178397.r1013301347@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.r1013301347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r902407638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/tensorrt/default.nix b/pkgs/applications/science/math/tensorrt/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # Used by autoPatchelfHook
> +  buildInputs = [
> +    cudatoolkit.cc.cc.lib # libstdc++
> +    cudatoolkit
> +    cudaPackages.cudnn
> +  ];
> +
> +  sourceRoot = "TensorRT-8.4.0.6";

Don't hardcode version numbers
