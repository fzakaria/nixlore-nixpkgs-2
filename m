From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 14 Dec 2022 02:11:16 +0000
Message-ID: <194345.rc1047940465@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1015913085@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1015913085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1047940465
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,32 @@
> [...]
> +
> +```nix
> +mkBinaryCache {
> +  rootPaths = [hello];
> +}
> +```
> +
> +- `rootPaths` specifies a list of root derivations. The transitive closure of these derivations will be copied into the cache.

I just want to push back on this one more time -- I went through and checked; in this section of the docs alone the style I used appears consistently in 15.1.2, 15.2.1, 15.2.4, 15.2.5, 15.3.1, 15.5. I would argue putting the arguments first in this one case is completely inconsistent and weird, and that it's perfectly understandable as-is.

However, I'm out of energy to bikeshed the docs, so if you still insist after consideration of the above then I'll make the change. Just let me know, and thanks for the continued reviews.
