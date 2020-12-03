From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Thu, 03 Dec 2020 05:03:45 +0000
Message-ID: <105364.rc534670585@nixpkgs.nixlore.dev>
In-Reply-To: <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r534670585
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,167 @@
> [...]
> +
> +Some examples will make this table clearer. Suppose there's some package that is being built with a `(build, host, target)` platform triple of `(foo, bar, baz)`. If it has a build-time library dependency, that would be a "host → build" dependency with a triple of `(foo, foo, *)` (the target platform is irrelevant). If it needs a compiler to be built, that would be a "build → host" dependency with a triple of `(foo, foo, *)` (the target platform is irrelevant). That compiler, would be built with another compiler, also "build → host" dependency, with a triple of `(foo, foo, foo)`.
> +
> +### Cross packaging cookbook {#ssec-cross-cookbook}
> +
> +Some frequently encountered problems when packaging for cross-compilation should be answered here. Ideally, the information above is exhaustive, so this section cannot provide any new information, but it is ludicrous and cruel to expect everyone to spend effort working through the interaction of many features just to figure out the same answer to the same common problem. Feel free to add to this list!
> +
> +**Q:** What if my package's build system needs to build a C program to be run under the build environment?

Anchors seems to have gotten lost. Either convert the questions to headings or add in-line anchors using [bracketed spans syntax](https://pandoc.org/MANUAL.html#extension-bracketed_spans) (`[]{#foo-bar}`).
