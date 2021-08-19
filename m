From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CHICKEN docs and updates
Date: Thu, 19 Aug 2021 19:57:18 +0000
Message-ID: <134514.rc692442294@nixpkgs.nixlore.dev>
In-Reply-To: <134514.rc691592501@nixpkgs.nixlore.dev>
References: <134514@nixpkgs.nixlore.dev> <134514.rc691592501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134514#discussion_r692442294
X-GitHub-Login: MostAwesomeDude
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

I just looked, and TIL that there is a `setupHook` on CHICKEN and eggs which configures a couple environment variables. I will add this new information into the doc for posterity, but it really does Just Work in the way which I described.
