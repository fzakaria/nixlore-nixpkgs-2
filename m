From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 01 Nov 2022 23:44:11 +0000
Message-ID: <194345.rc1011004560@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1010158077@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1010158077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1011004560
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

Yeah true, we don't have any standard yet and I think it would be worth writing it down. (I would if time was not severely limited and the list of "would be great to have" items was not growing without bounds.) 

Like all reviews here, this one about definition lists is just my personal opinion and I can't and don't want to tell anyone what to do. But I think more precise semantics is always better, and the cost here is negligible (in fact I think it's already a short term saving, because it already has more structure in the markdown source than unordered lists) and I try to keep it down for you offering a ready-made diff to pick up.

I'd rather have someone stumble over inconsistent formatting and possibly offer a fix than perpetuating a strictly inferior approach. Feel free to disagree. :)
