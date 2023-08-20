From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Sun, 20 Aug 2023 15:59:52 +0000
Message-ID: <250352.rc1299399560@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299379704@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299379704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1299399560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,18 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
>  ## Quick Start to Adding a Package
>  
> -To add a package to Nixpkgs:
> +Each new package has a cost for the maintainers, Hydra and users downloading
> +Nixpkgs. Before adding a new package, please consider the following questions:
> +* Does the package have a release?
> +* How realistic is it that it will be used by other people?
> +* Are you going to maintain the package?

A more reasonable timeframe would be whether they indent to support it throughout the next NixOS release cycle, but I'm fine with a good faith commitment as well.
