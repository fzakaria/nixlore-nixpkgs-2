From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: Fix building by adding pkgconfig as input
Date: Wed, 28 Jun 2023 13:57:13 +0000
Message-ID: <240330.rc1245254275@nixpkgs.nixlore.dev>
In-Reply-To: <240330.patch.fd8962162ac2@nixpkgs.nixlore.dev>
References: <240330@nixpkgs.nixlore.dev> <240330.patch.fd8962162ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240330#discussion_r1245254275
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
> @@ -5,6 +5,7 @@
>  , mpi4py
>  , numpy
>  , precice
> +, pkgconfig

```suggestion
, pkg-config
```

The other one is an alias.
