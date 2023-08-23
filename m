From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 13:12:20 +0000
Message-ID: <250352.rc1302998828@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1302928985@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1302928985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1302998828
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,25 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
> -To add a package to Nixpkgs:
> +Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
> +
> +Before adding a new package, please consider the following questions:
> +
> +* Is the package ready for general use? We don't want to include projects that are going to be abandoned immediately. In case of doubt, check with upstream.
> +* Does the project have a license?
> +* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

The license one is sort of related to the maturity point, that's why I put them together.
