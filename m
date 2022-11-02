From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 02 Nov 2022 00:51:49 +0000
Message-ID: <194345.rc1011035336@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1010158077@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1010158077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1011035336
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,13 @@
> [...]
> +
> +```nix
> +mkBinaryCache {
> +  rootPaths = [hello];
> +}
> +```
> +
> +- `rootPaths` specifies a list of root derivations. The transitive closure of these derivations will be copied into the cache.

I would say "strictly inferior" is strong words when talking about a weird extended Markdown syntax that most people don't remember :P. And also implementing such changes in a scattershot way and hoping someone comes along later to fix the rest is the wrong way to do things; it should be in its own PR. I'd prefer not to be the person who messes up the consistency of the docs in this PR.
