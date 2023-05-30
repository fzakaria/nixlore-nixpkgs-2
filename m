From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 30 May 2023 21:58:04 +0000
Message-ID: <234651.rc1210863633@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1210863633
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +There's no uniform standard about the input type of the builders. The trivial builders tends to have various input types for convenience, but language- or framework-specific builders tends to follow the style of `stdenv.mkDerivation`, which accepts an attribute set or a fixed-point function of attribute set.
> +
> +## Recursive attribute support in buirders {#sec-builders-recursive}
> +
> +The builder that accepts a fixed-point function is known to support recursive attributes. As [`stdenv.mkDerivation`'s support of recursive attributes](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style buirders don't nessesarily support recursive attributes.
> +
> +The Nixpkgs Library function `lib.extendRecursiveBuilder` can be used to define a builders with recursive attributes support from an existing one. Suppose we would like to define a builder `mkLocalDerivaiton`, we could write the following in `pkgs/path/to/local-derivation/default.nix`:

```suggestion
The Nixpkgs library function `lib.extendRecursiveBuilder` can be used to define a builders with recursive attributes support from an existing one.

### Example

Suppose we would like to define a builder `mkLocalDerivaiton`, we could write the following in `pkgs/path/to/local-derivation/default.nix`:
```

Please link to the anchor of the reference docs for that function.
