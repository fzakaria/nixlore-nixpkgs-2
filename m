From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Tue, 21 Apr 2026 11:54:19 +0000
Message-ID: <127115.rc3117213411@nixpkgs.nixlore.dev>
In-Reply-To: <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev> <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#discussion_r3117213411
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -70,15 +72,17 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
> [...]
>  This is a rather philosophical description that isn't very Nixpkgs-specific. For an overview of all the relevant attributes given to `mkDerivation`, see [](#ssec-stdenv-dependencies). For a description of how everything is implemented, see [](#ssec-cross-dependency-implementation).
>  :::
>  
> -In this section we explore the relationship between both runtime and build-time dependencies and the 3 Autoconf platforms.
> +In this section we explore the relationship between both run-time and build-time dependencies and the 3 Autoconf platforms.
>  
> -A run time dependency between two packages requires that their host platforms match. This is directly implied by the meaning of "host platform" and "runtime dependency": The package dependency exists while both packages are running on a single host platform.
> +A run time dependency between two packages requires that their host platforms match. This is directly implied by the meaning of "host platform" and "run-time dependency": The package dependency exists while both packages are running on a single host platform.

This is not worth the diff noise of this PR, and not worth of a change in general IMO:

https://english.stackexchange.com/questions/67013/runtime-run-time-and-run-time
