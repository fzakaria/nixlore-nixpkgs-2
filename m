From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 24 Aug 2023 09:01:26 +0000
Message-ID: <245623.rc1304027511@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1304027511
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +- `"regular"`, `"symlink"`, `"unknown"` or any other non-`"directory"` string:
> +  A nested file with its filetype.
> +  These specific strings are chosen to be compatible with `builtins.readDir` for a simpler implementation.
> +  Distinguishing between different file types is not strictly necessary for the functionality this library,
> +  but it does allow nicer printing of file sets.
> +
> +- `null`:
> +  A file or directory that's recursively not included.

```suggestion
  A file or directory that is excluded from the tree.
  It may still exist on the file system.
```
