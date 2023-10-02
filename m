From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Mon, 02 Oct 2023 05:22:43 +0000
Message-ID: <250352.rc1342289982@nixpkgs.nixlore.dev>
In-Reply-To: <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1342289982
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,24 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
> -To add a package to Nixpkgs:
> +We welcome new contributors of new packages to Nixpkgs, arguably the greatest software database known. However, each new package comes with a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
> +
> +Before adding a new package, please consider the following questions:
> +
> +* Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
> +* Does the project have a clear license statement? Remember that softwares are unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
> +* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

The list seems to be missing a explicit bullet point about novelty programs and programs with multiple implementations in nixpkgs already

See https://github.com/NixOS/nixpkgs/pull/258479 which adds a 4th implementation of lolcat
