From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 04 Apr 2023 23:39:27 +0000
Message-ID: <217243.rc1157865094@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1157865094
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -362,6 +364,42 @@ Unless set to `false`, some build systems with good support for parallel buildin
> [...]
> + - Users don't have to sift through unnecessary attributes when exploring a package in the `nix repl`.
> + - Users can confidently use non-standard attributes that a package provides.
> + - Package authors know which variables are intended for use by the builder. They can change the builder environment with confidence that they don't break consumers of their package.
> + - It is a little bit more efficient in terms of CPU cycles and memory use.
> +
> +##### What to do when warned {#warning-package-attr-impl-detail}
> +
> +If you encounter the warning `The attribute ... of package ... is an implementation detail`, you are invited to help us explicitly support ways in which a package attribute set may used, so that Nixpkgs contributors and users will be aware of your use case.

This could be phrased to be more immediately actionable.

```suggestion
If you encounter the warning `The attribute ... of package ... is an implementation detail`, please make Nixpkgs contributors and users aware of your particular use case, and help providing explicit ways to use package attribute sets, by opening an [issue](https://github.com/NixOS/nixpkgs/issues) or (https://github.com/NixOS/nixpkgs/pulls).
```
