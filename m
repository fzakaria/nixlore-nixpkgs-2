From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 09:40:10 +0000
Message-ID: <250352.rc1302758576@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299445040@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299445040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1302758576
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,20 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
>  
>  ## Quick Start to Adding a Package
>  
> -To add a package to Nixpkgs:
> +Each new package has a cost for the maintainers, Hydra and users downloading
> +Nixpkgs. Before adding a new package, please consider the following questions:
> +* Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.

Ok, I addressed this in d5f8b87b2ece652c722a0091c793465e005f6406 . I tried compressing the decision tree so it doesn't become a full D&D adventure.
