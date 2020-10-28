From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Wed, 28 Oct 2020 16:02:14 +0000
Message-ID: <101933.rc513566337@nixpkgs.nixlore.dev>
In-Reply-To: <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r513566337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +assert (!blas.isILP64) && (!lapack.isILP64);
> +
> +with stdenv.lib;
> +
> +let
> +  majorVersion = "1";
> +  minorVersion = "5";
> +  maintenanceVersion = "2";

Is this really needed? Seems bloated to me.
