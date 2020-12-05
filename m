From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Sat, 05 Dec 2020 05:43:30 +0000
Message-ID: <105364.rc536520370@nixpkgs.nixlore.dev>
In-Reply-To: <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r536520370
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,185 @@
> [...]
> +
> +`platform`
> +
> +: This is, quite frankly, a dumping ground of ad-hoc settings (it's an attribute set). See `lib.systems.platforms` for examples—there's hopefully one in there that will work verbatim for each platform that is working. Please help us triage these flags and give them better homes!
> +
> +### Theory of dependency categorization {#ssec-cross-dependency-categorization}
> +
> +> **Note**: This is a rather philosophical description that isn't very Nixpkgs-specific. For an overview of all the relevant attributes given to `mkDerivation`, see [Specifying dependencies](#ssec-stdenv-dependencies). For a description of how everything is implemented, see [Implementation of dependencies](#ssec-cross-dependency-implementation).

I think @jtojnar has admonitions working in https://github.com/NixOS/nixpkgs/pull/105284 so we should probably try to use that here too.

We can let you know when that is merged and we can rebase this on master and continue.
