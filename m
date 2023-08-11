From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Fri, 11 Aug 2023 19:32:55 +0000
Message-ID: <245623.rc1291711784@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283602994@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283602994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1291711784
X-GitHub-Login: infinisil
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

I now added a section for this into the internal document: https://github.com/tweag/nixpkgs/blob/fileset.toSource/lib/fileset/README.md#to-update-in-the-future
