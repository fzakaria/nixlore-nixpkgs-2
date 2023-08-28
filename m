From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 10:24:18 +0000
Message-ID: <245623.rc1307240956@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307240956
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +- (+) This gives us the guarantee that adding new files to a project never breaks a file set expression.
> +  This also exists in a lesser form for removed files, where only removing files referenced by paths coerced to file sets can break a file set expression.
> +- (+) This can be removed later, if we discover it's too restrictive
> +- (-) It leads to errors when a sensible result could be returned, such as in the above example.
> +
> +### Empty directories
> +
> +File sets strictly can only represent a _set_ of local files, directories on their own are not representable.

```suggestion
File sets can only represent a _set_ of local files, directories on their own are not representable.
```
