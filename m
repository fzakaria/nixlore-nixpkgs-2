From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Mon, 14 Feb 2022 05:16:24 +0000
Message-ID: <159099.rc805510525@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc805208999@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc805208999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805510525
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -108,7 +108,8 @@ let
>        libjpeg_turbo
>        numpy
>        pkgs.flatbuffers
> -      pkgs.protobuf
> +      # See https://github.com/google/jax/issues/9534.
> +      pkgs.protobuf3_12

Implemented the patch solution in https://github.com/NixOS/nixpkgs/pull/159099/commits/f3753388ad7291ee20f9bd07c25b9a66ed62269a. Not as messy as I expected!
