From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudnn: 8.3.0 -> 8.3.2
Date: Wed, 16 Mar 2022 23:32:41 +0000
Message-ID: <164338.rc828533391@nixpkgs.nixlore.dev>
In-Reply-To: <164338.patch.7618e2eab4cb@nixpkgs.nixlore.dev>
References: <164338@nixpkgs.nixlore.dev> <164338.patch.7618e2eab4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164338#discussion_r828533391
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4589,21 +4589,27 @@ with pkgs;
> [...]
>      cudnn_8_3_cudatoolkit_11_3
>      cudnn_8_3_cudatoolkit_11_4
>      cudnn_8_3_cudatoolkit_11_5
> +    cudnn_8_3_cudatoolkit_10
>      cudnn_8_3_cudatoolkit_11;
>  
> -  cudnn = cudnn_7_6_cudatoolkit_10;
> +  # TODO(samuela): This is old and should be upgraded to 8.3 at some point.

If it's too old, why do we keep it as a default?
