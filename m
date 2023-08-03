From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 18:12:38 +0000
Message-ID: <245623.rc1283555461@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283551285@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283551285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283555461
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,85 @@
> [...]
> +## Influence tracking {#sec-fileset-influence-tracking}
> +
> +File sets internally track the top-most directory that could have an influence on the included files.
> +This is used by [`toSource`](#function-library-lib.fileset.toSource) to ensure that only files under the `root` can be included.
> +
> +### Example {#sec-fileset-influence-tracking-example}
> +
> +Assume we are in a local directory with a file hierarchy like this:

```suggestion
Assume write the file `default.nix` in a hierarchy like this:
<!-- TODO: maybe reference "base directory" when defined in the nix manual? -->
```
