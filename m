From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Wed, 11 Oct 2023 11:01:02 +0000
Message-ID: <257356.rc1354726437@nixpkgs.nixlore.dev>
In-Reply-To: <257356.rc1354696877@nixpkgs.nixlore.dev>
References: <257356@nixpkgs.nixlore.dev> <257356.rc1354696877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356#discussion_r1354726437
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -276,6 +278,45 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +    with the first argument being evaluated first if needed.
> +
> +    Type:
> +      intersection :: FileSet -> FileSet -> FileSet
> +
> +    Example:
> +      # Limit the selected files to the ones in ./., so only ./src and ./Makefile
> +      intersection ./. (unions [ ../LICENSE ./src ./Makefile ])

`fileFilter` doesn't exist yet, but I just opened the PR for it yesterday: https://github.com/NixOS/nixpkgs/pull/260265

I can add this example in the PR once this one is merged
