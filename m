From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 27 Sep 2023 19:24:47 +0000
Message-ID: <256417.rc1339103729@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.5bbe67bf67b5@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.5bbe67bf67b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339103729
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -203,22 +210,22 @@ rec {
>        // value;
>  
>    /*
> -    Simplify a filesetTree recursively:
> -    - Replace all directories that have no files with `null`
> +    A normalisation of a filesetTree suitable for use in builtins.path-based filtering:

```suggestion
    A normalisation of a filesetTree suitable filtering with `builtins.path`:
```
