From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudnn: 7.6.5 -> 8.3.2
Date: Thu, 31 Mar 2022 18:53:04 +0000
Message-ID: <166533.rc839924528@nixpkgs.nixlore.dev>
In-Reply-To: <166533.rc839493578@nixpkgs.nixlore.dev>
References: <166533@nixpkgs.nixlore.dev> <166533.rc839493578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166533#discussion_r839924528
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
> @@ -81,31 +81,27 @@ rec {
>    cudnn_8_1_cudatoolkit_11_2 = cudnn_8_1_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_11_2; };
>  
>    cudnn_8_1_cudatoolkit_10 = cudnn_8_1_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_10; };
> -  cudnn_8_1_cudatoolkit_11 = cudnn_8_1_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_11; };

Ah good catch! fixed in https://github.com/NixOS/nixpkgs/pull/166533/commits/5e686a3a78df40f06b0c1dc064b130fe4a9d9318
