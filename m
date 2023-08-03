From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 18:59:54 +0000
Message-ID: <245623.rc1283602994@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283602994
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    `root` has to be a directory.
> +
> +    :::{.note}
> +    Changing `root` only affects the directory structure of the resulting store path, it does not affect which files are included.
> +    :::
> +
> +  - `fileset` (required): The file set whose files to import into the store.
> +    Currently the only way to construct file sets is using [implicit coercion from paths](#sec-fileset-path-coercion).

Make sure you can find all of these time dependent statements again later.
