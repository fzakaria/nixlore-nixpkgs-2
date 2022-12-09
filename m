From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:54:12 +0000
Message-ID: <205190.rc1044330033@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044330033
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +  E.g. With lists it would be very easy to just use `lib.lists.init` to get the parent directory, but then it breaks for `.`, represented as `[ ]`
> +- :heavy_plus_sign: `+` is convenient and doesn't work on lists and attribute sets
> +  - :heavy_minus_sign: Shouldn't use `+` anyways, we export safer functions for path manipulation
> +
> +
> +
> +### Parents
> +[parents]: #parents

"parents" are ambiguous. We're dealing with expressing the "parent directory relation". Also, always use singular in documentation.

```suggestion
### Parent directory
[parents]: #parent-directory
```
