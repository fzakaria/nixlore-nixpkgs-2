From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 18:43:08 +0000
Message-ID: <108562.rc553513390@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552655689@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552655689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553513390
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,92 @@
> [...]
> +    gfortran = gfortran;
> +    autoreconfHook = autoreconfHook;
> +    lapack = lapack;
> +    blas = blas;
> +  };
> +
> +  io = callPackage ../development/octave-modules/io {
> +    enableJava = true;

This is a bit of a moot point, since [io-2.4.13   Release Date: 2019-10-15](https://sourceforge.net/p/octave/io/ci/default/tree/NEWS), when the explicit dependency on java was removed, as java support should be built into octave.
