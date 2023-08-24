From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 24 Aug 2023 08:09:46 +0000
Message-ID: <245623.rc1303964832@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1303964832
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,50 @@
> [...]
> +Such path arguments are implicitly coerced to file sets containing all files under that path:
> +- A path to a file turns into a file set containing that single file.
> +- A path to a directory turns into a file set containing all files _recursively_ in that directory.
> +
> +If the path points to a non-existent location, an error is thrown.
> +
> +::: {.note}
> +Just like git, file sets cannot represent empty directories.

```suggestion
Just like in Git, file sets cannot represent empty directories.
```
