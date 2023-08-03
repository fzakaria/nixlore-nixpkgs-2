From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 17:40:56 +0000
Message-ID: <245623.rc1283523634@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283523634
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,85 @@
> +# File sets {#sec-fileset}
> +
> +The [`lib.fileset`](#sec-functions-library-fileset) library allows you to work with _file sets_.
> +File sets efficiently represent a precise set of local files that should be imported into the Nix store and be available to a derivation.
> +They can easily be created and combined for complex behavior.
> +
> +These sections apply to the entire library, see the [function reference](#sec-functions-library-fileset) for function-specific documentation.

```suggestion
<!-- TODO: prepend this file to the generated docs; make it a single section -->
These sections apply to the entire library, see the [function reference](#sec-functions-library-fileset) for function-specific documentation.
```
