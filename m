From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Sun, 20 Aug 2023 15:55:13 +0000
Message-ID: <250352.rc1299399029@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299396782@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299396782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1299399029
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,18 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
>  
>  ## Quick Start to Adding a Package
>  
> -To add a package to Nixpkgs:
> +Each new package has a cost for the maintainers, Hydra and users downloading
> +Nixpkgs. Before adding a new package, please consider the following questions:
> +* Does the package have a release?

I don't think there is a good universal metric, and I don't think there can be. 

If what we care about is whether the package ready for general use, we should start by asking «Is the package ready for general use?» Sure, nothing wrong with adding «For example, if the author(s) is/are working towards the first release, it is probably too early.»

Quicklisp for one example is half-full of packages that don't bother with versions and just publish commits fixing whatever small bugs are discovered.
