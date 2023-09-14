From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 10:30:27 +0000
Message-ID: <255025.rc1325746791@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325746791
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -78,20 +120,27 @@ The only way to change which files get added to the store is by changing the `fi
> [...]
>        (required) The file set whose files to import into the store.
> -      Currently the only way to construct file sets is using [implicit coercion from paths](#sec-fileset-path-coercion).
> -      If a directory does not recursively contain any file, it is omitted from the store path contents.
> +      File sets can be created using other functions in this library.
> +      This argument can also be a path,
> +      which gets [implicitly coerced to a file set](#sec-fileset-path-coercion).
> +
> +

Could you reference an issue?
