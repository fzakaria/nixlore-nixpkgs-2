From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: 8.7.0
Date: Thu, 09 Feb 2023 04:28:26 +0000
Message-ID: <215226.rc1100969177@nixpkgs.nixlore.dev>
In-Reply-To: <215226.rc1099579272@nixpkgs.nixlore.dev>
References: <215226@nixpkgs.nixlore.dev> <215226.rc1099579272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215226#discussion_r1100969177
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -148,22 +148,38 @@ final: prev: let
>          supportedCudaVersions = [ "11.0" "11.1" "11.2" "11.3" "11.4" "11.5" "11.6" "11.7" "11.8" ];
>        }
>      ];
> +    "8.7.0" = [
> +      rec {
> +        fileVersion = "10.2";
> +        fullVersion = "8.7.0.84";
> +        hash = "065m4bwdz3fd144gkgb08af1bpvxxsvbsbslv3av669yrylmm63d";

Just pushed the fix. Is this also the case for elsewhere? For example, in my PR to bump CUDA 12.0.0 to 12.0.1: https://github.com/NixOS/nixpkgs/pull/215229.
