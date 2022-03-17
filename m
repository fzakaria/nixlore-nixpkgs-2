From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudnn: 8.3.0 -> 8.3.2
Date: Thu, 17 Mar 2022 03:42:32 +0000
Message-ID: <164338.rc828728577@nixpkgs.nixlore.dev>
In-Reply-To: <164338.rc828532771@nixpkgs.nixlore.dev>
References: <164338@nixpkgs.nixlore.dev> <164338.rc828532771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164338#discussion_r828728577
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
> @@ -1,77 +1,120 @@
> [...]
> +        "10.1" = "sha256-fq7IA5osMKsLx1jTA1iHZ2k972v0myJIWiwAvy4TbLM=";
> +      }."${cudatoolkit.majorVersion}";
> +    };
>    };
> +  cudnn_7_6_cudatoolkit_10_1 = cudnn_7_6_cudatoolkit_10_0.override { cudatoolkit = cudatoolkit_10_1; };
>  
> -  cudnn_7_6_cudatoolkit_10 = cudnn_7_6_cudatoolkit_10_2;
> +  cudnn_7_6_cudatoolkit_10 = cudnn_7_6_cudatoolkit_10_0.override { cudatoolkit = cudatoolkit_10; };

done in https://github.com/NixOS/nixpkgs/pull/164338/commits/7618e2eab4cb8c1c536b2b660d4c47d818a50e8a
