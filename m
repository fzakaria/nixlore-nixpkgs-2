From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 12 Apr 2023 13:27:31 +0000
Message-ID: <210423.rc1164136592@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1164136592
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +174,104 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +  /*
> +  Remove a first prefix path from a second path, the result is a normalised subpath string, see `lib.path.subpath.normalise`.
> +  Throws an error if the second path doesn't start with the prefix, see `lib.path.hasPrefix`.
> +  Throws an error if the first and the second path don't share the same filesystem root.
> +
> +  Laws:
> +
> +  - Inverses `append` for normalised subpaths:

```suggestion
  - Inverts `append` for normalised subpaths:
```

Inverses is the plural of the noun; not a verb.
