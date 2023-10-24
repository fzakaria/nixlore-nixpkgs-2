From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Tue, 24 Oct 2023 09:35:53 +0000
Message-ID: <259065.rc1369883018@nixpkgs.nixlore.dev>
In-Reply-To: <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1369883018
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -317,6 +318,58 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +
> +    Example:
> +      # Create a file set containing all files from the current directory,
> +      # except ones under ./tests
> +      difference ./. ./tests
> +
> +      let
> +        # A list of Nix files

```suggestion
        # A set of Nix-related files
```

`nix/` may contain non-`.nix` files, which could be considered non-Nix.
