From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Thu, 17 Feb 2022 12:40:36 +0000
Message-ID: <158218.rc809005983@nixpkgs.nixlore.dev>
In-Reply-To: <158218.patch.6052a2f48ce8@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev> <158218.patch.6052a2f48ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#discussion_r809005983
X-GitHub-Login: SuperSandro2000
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

How likely is it that someone is using the old aliases?
