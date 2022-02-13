From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Sun, 13 Feb 2022 21:48:11 +0000
Message-ID: <159099.rc805419902@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc805208999@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc805208999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805419902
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

I guess these are the sorts of cases where dynamic linking is so annoying...
