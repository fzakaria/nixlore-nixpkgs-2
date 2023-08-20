From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Sun, 20 Aug 2023 15:25:48 +0000
Message-ID: <250352.rc1299395280@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299379704@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299379704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1299395280
X-GitHub-Login: zimbatm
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

It's a good question, I don't know.

On the surface, it seems reasonable. But it also opens up new questions like what is the appropriate duration, is there a single duration that works for all packages, and what happens if they don't respect that commitment?

Or we ask the contributor to make a good-faith commitment and leave it unspecified.
