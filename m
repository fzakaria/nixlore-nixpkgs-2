From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Wed, 26 Aug 2020 21:03:44 +0000
Message-ID: <95824.rc477587879@nixpkgs.nixlore.dev>
In-Reply-To: <95824.rc475051963@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev> <95824.rc475051963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#discussion_r477587879
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
> @@ -272,31 +269,26 @@ let
>        runHook postConfigure
>      '';
>  
> -    # FIXME: Tensorflow uses dlopen() for CUDA libraries.
> -    NIX_LDFLAGS = lib.optionalString cudaSupport "-lcudart -lcublas -lcufft -lcurand -lcusolver -lcusparse -lcudnn";

yeah
