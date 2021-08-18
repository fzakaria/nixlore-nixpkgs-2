From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CHICKEN docs and updates
Date: Wed, 18 Aug 2021 20:48:54 +0000
Message-ID: <134514.rc691592501@nixpkgs.nixlore.dev>
In-Reply-To: <134514.patch.5bbb538e7261@nixpkgs.nixlore.dev>
References: <134514@nixpkgs.nixlore.dev> <134514.patch.5bbb538e7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134514#discussion_r691592501
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +## Using Eggs
> +
> +Eggs described in nixpkgs are available inside the
> +`chickenPackages.chickenEggs` attrset. Including an egg as a build input is
> +done in the typical Nix fashion. For example, to include support for [SRFI
> +189](https://srfi.schemers.org/srfi-189/srfi-189.html) in a derivation, one
> +might write:

Is there anything special how this works? E. g. are there any chicken-specific environment variables and setup hooks involved?
