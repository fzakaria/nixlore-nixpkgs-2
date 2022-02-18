From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Fri, 18 Feb 2022 00:30:36 +0000
Message-ID: <158218.rc809582706@nixpkgs.nixlore.dev>
In-Reply-To: <158218.rc809005983@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev> <158218.rc809005983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#discussion_r809582706
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4532,18 +4532,24 @@ with pkgs;
> [...]
> -    cudnn_cudatoolkit_11_0
> -    cudnn_cudatoolkit_11_1
> -    cudnn_cudatoolkit_11_2
> -    cudnn_cudatoolkit_11_3
> -    cudnn_cudatoolkit_11_4;
> -
> -  cudnn = cudnn_cudatoolkit_10;
> +    cudnn_7_4_cudatoolkit_10_0

Done in https://github.com/NixOS/nixpkgs/pull/158218/commits/6052a2f48ce86e8e5808b02b4a197d20a3d73876. There's still lots of things point at old versions that can/should be upgraded, but I'll leave that for a future PR to keep things as small and simple as possible.
