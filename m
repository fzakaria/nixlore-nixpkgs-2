From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudnn: 7.6.5 -> 8.3.2
Date: Thu, 31 Mar 2022 11:21:59 +0000
Message-ID: <166533.rc839493578@nixpkgs.nixlore.dev>
In-Reply-To: <166533.patch.5e686a3a78df@nixpkgs.nixlore.dev>
References: <166533@nixpkgs.nixlore.dev> <166533.patch.5e686a3a78df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166533#discussion_r839493578
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
> @@ -81,31 +81,27 @@ rec {
>    cudnn_8_1_cudatoolkit_11_2 = cudnn_8_1_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_11_2; };
>  
>    cudnn_8_1_cudatoolkit_10 = cudnn_8_1_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_10; };
> -  cudnn_8_1_cudatoolkit_11 = cudnn_8_1_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_11; };

Deleted from `cudnn/default.nix` but, apparently, still `inherit`-ed in `all-packages.nix`: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/101
