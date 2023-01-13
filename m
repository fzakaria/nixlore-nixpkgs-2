From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Fri, 13 Jan 2023 11:53:10 +0000
Message-ID: <210423.rc1069322415@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1069322415
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +
> +  - Equivalent to whether some subpath exists that can be appended to the first path to get the second path:
> +
> +        isDescendantOf p q <-> exists s . p + ("/" + s) == q
> +
> +  - isDescendantOf is a non-strict partial order over the set of all path values:
> +
> +    https://en.wikipedia.org/wiki/Partially_ordered_set#Non-strict_partial_order

```suggestion
  - isDescendantOf is a [non-strict partial order] over the set of all path values:

    [non-strict partial order]: https://en.wikipedia.org/wiki/Partially_ordered_set#Non-strict_partial_order
```
