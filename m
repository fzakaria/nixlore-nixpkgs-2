From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Wed, 23 Aug 2023 11:51:15 +0000
Message-ID: <250753.rc1302900941@nixpkgs.nixlore.dev>
In-Reply-To: <250753.rc1301693917@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.rc1301693917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1302900941
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,183 @@
> [...]
> +    sha256 = "sha256-AWzhsrDXyZrQN2bd0Ng/XlE8v02x7QWTiFTyaAuRXSw=";
> +  };
> +  cub = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "cub";
> +    rev = "1.10.0";
> +    sha256 = "sha256-JyyNaTrtoSGiMP7tVUu9lFL07lyfJzRTVtx8yGy6/BI=";
> +  };

@SomeoneSerge good catch, thanks! Fixed. I've tested the change locally on a CUDA-capable GPU, and the tests still pass.
