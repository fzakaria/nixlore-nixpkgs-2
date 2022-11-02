From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 02 Nov 2022 01:40:21 +0000
Message-ID: <194345.rc1011060095@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1010158077@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1010158077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1011060095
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

I think I'll switch this PR back to a normal list if that's all right with you. I consider it bad form to introduce inconsistency. In the current world, switching to definition lists is an unrelated change and unrelated changes should not be piggybacked onto random PRs. I agree with you definition lists look slightly better when formatted, and I'd encourage you to write a PR to switch the docs over! Doing it in one fell swoop is infinitely preferable IMO because then there's a clear/unified place for discussion to happen, and a clear single commit to blame/revert if needed.
