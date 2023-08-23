From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 13:13:17 +0000
Message-ID: <250352.rc1303000071@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1302964683@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1302964683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1303000071
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,25 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
>  ## Quick Start to Adding a Package
>  
> -To add a package to Nixpkgs:
> +Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
> +
> +Before adding a new package, please consider the following questions:
> +
> +* Is the package ready for general use? We don't want to include projects that are going to be abandoned immediately. In case of doubt, check with upstream.

These points seem close enough that they can be handled by that single point. Let's keep the list as short as possible.
