From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 24 Aug 2023 08:07:20 +0000
Message-ID: <245623.rc1303962272@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1303962272
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,50 @@
> [...]
> +
> +# File sets {#sec-fileset}
> +
> +The [`lib.fileset`](#sec-functions-library-fileset) library allows you to work with _file sets_.
> +A file set represents a mathematical set containing local files that should be added to the Nix store and be available for use by Nix derivation.
> +File sets are easy and safe to use, providing obvious and composable semantics with good error messages to prevent mistakes.
> +
> +These sections apply to the entire library, see the [function reference](#sec-functions-library-fileset) for function-specific documentation.

```suggestion
These sections apply to the entire library.
See the [function reference](#sec-functions-library-fileset) for function-specific documentation.
```
