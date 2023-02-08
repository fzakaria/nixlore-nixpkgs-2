From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: 8.7.0
Date: Wed, 08 Feb 2023 02:31:00 +0000
Message-ID: <215226.rc1099579272@nixpkgs.nixlore.dev>
In-Reply-To: <215226.patch.6b3a6e72326b@nixpkgs.nixlore.dev>
References: <215226@nixpkgs.nixlore.dev> <215226.patch.6b3a6e72326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215226#discussion_r1099579272
X-GitHub-Login: mweinelt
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

You can only use hash with SRI hashes. Please clear the value, then try to build the package and it will give you an SRI hash with recent nix versions.
