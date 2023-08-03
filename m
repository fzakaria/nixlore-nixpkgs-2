From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 18:51:02 +0000
Message-ID: <245623.rc1283594367@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283594367
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  The name of the store path is always "source".
> +  The result can be turned to the store path string using string interpolation.
> +  This allows a file set to be used as a source for derivations.
> +
> +  The argument is an attribute set with these attributes:
> +
> +  - `root` (required): The local [path](https://nixos.org/manual/nix/stable/language/values.html#type-path) that should be at the root of the resulting store path.
> +    Paths in [strings](https://nixos.org/manual/nix/stable/language/values.html#type-string), including Nix store paths, cannot be passed to `root`.

```suggestion
    Paths in [strings](https://nixos.org/manual/nix/stable/language/values.html#type-string), including Nix store paths, cannot be passed as `root`.
```
