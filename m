From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 17:42:36 +0000
Message-ID: <245623.rc1283525318@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283525318
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,85 @@
> [...]
> +These sections apply to the entire library, see the [function reference](#sec-functions-library-fileset) for function-specific documentation.
> +
> +The file set library is currently very limited but is being expanded to include more functions over time.
> +
> +## Implicit coercion from paths to file sets {#sec-fileset-path-coercion}
> +
> +All functions accepting file sets as arguments can also accept [paths](https://nixos.org/manual/nix/stable/language/values.html#type-path) as arguments.
> +Such paths arguments are implicitly coerced to file sets containing all files under that path:

```suggestion
Such path arguments are implicitly coerced to file sets containing all files under that path:
```
