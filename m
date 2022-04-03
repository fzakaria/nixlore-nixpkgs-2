From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sun, 03 Apr 2022 03:30:10 +0000
Message-ID: <166784.rc841154597@nixpkgs.nixlore.dev>
In-Reply-To: <166784.rc840354284@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev> <166784.rc840354284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#discussion_r841154597
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  passthru = {
> +    inherit cudatoolkit;
> +  };

👍🏻
