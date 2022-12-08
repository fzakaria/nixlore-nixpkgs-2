From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:35:49 +0000
Message-ID: <126213.rc1043747532@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043747532
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -312,34 +393,47 @@ rec {
> [...]
>  
> -  /* Apply a function to each element in an attribute set.  The
> -     function takes two arguments --- the attribute name and its value
> -     --- and returns the new value for the attribute.  The result is a
> -     new attribute set.
> +  /* Apply a function to each element in an attribute set, creating a new attribute set.
> +
> +     Provides a backwards-compatible interface of `builtins.mapAttrs` for Nix version older than 2.1.

```suggestion
```
