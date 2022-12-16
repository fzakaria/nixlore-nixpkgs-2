From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 16 Dec 2022 07:27:11 +0000
Message-ID: <194345.rc1050443575@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1015913085@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1015913085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1050443575
X-GitHub-Login: fricklerhandwerk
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

> The suggestions are just suggestions

> You don't have to agree, you own this code after all.

No insisting to be found here. :)
