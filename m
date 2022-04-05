From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: fix dependencies
Date: Tue, 05 Apr 2022 01:32:59 +0000
Message-ID: <167259.rc842262015@nixpkgs.nixlore.dev>
In-Reply-To: <167259.patch.cf3c392b644b@nixpkgs.nixlore.dev>
References: <167259@nixpkgs.nixlore.dev> <167259.patch.cf3c392b644b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167259#discussion_r842262015
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -90,5 +90,5 @@ rec {
>    # latest cudnn, nccl, cutensor, etc! It sometimes happens that CUDA versions
>    # are released prior to compatibility with the rest of the ecosystem. And
>    # don't forget to request a review from @NixOS/cuda-maintainers!
> -  cudatoolkit_11 = cudatoolkit_11_5;
> +  cudatoolkit_11 = cudatoolkit_11_4; # update to 11.5 or 11.6 when pytorch reaches 1.11

This is from https://github.com/NixOS/nixpkgs/pull/167250
Sorry for confusion
