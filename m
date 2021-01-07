From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 18:45:13 +0000
Message-ID: <108562.rc553514443@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552655779@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552655779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553514443
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,92 @@
> [...]
> +    autoreconfHook = autoreconfHook;
> +    lapack = lapack;
> +    blas = blas;
> +  };
> +
> +  io = callPackage ../development/octave-modules/io {
> +    enableJava = true;
> +    jdk = jdk;

Understood. As mentioned in https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553513390, this has become a moot point for the `io` package. 
However, the `ltfat` package does require a JRE, which I can pass from octave. I will have to handle that later, when I figure out what is causing `ltfat` to have problems building.
