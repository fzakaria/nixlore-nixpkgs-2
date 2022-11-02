From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 02 Nov 2022 01:09:06 +0000
Message-ID: <194345.rc1011044641@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1010158077@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1010158077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1011044641
X-GitHub-Login: fricklerhandwerk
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

Markdown just happens to be the agreed-upon least terrible tool we have available. I fully understand your sentiment about introducing inconsistency. Do you have a proposal that has a high chance to actually be implemented? My intuition is, and I may well be wrong, that making changes incrementally while people are already at it, and discussing the merits, as we do now, even at the cost of temporary and potentially long-standing inconsistencies is much more probable to build up momentum for substantial change. Big Bang updates are risky and require much more dedication to pull through. Maybe I'm overestimating the total effort to convert all argument lists to a different format, for example, but there are many sweeping changes, not just in documentation, that many will welcome and still no one has done.

Anyway, just my two cents.
