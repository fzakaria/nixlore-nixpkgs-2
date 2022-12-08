From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:33:19 +0000
Message-ID: <126213.rc1043745460@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043745460
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -219,15 +262,27 @@ rec {
> [...]
> +    # The set to get the named attributes from
> +    attrs: genAttrs names (name: attrs.${name});
>  
>    /* Collect each attribute named `attr' from a list of attribute
>       sets.  Sets that don't contain the named attribute are ignored.
>  
> +     Provides a backwards-compatible interface of `builtins.catAttrs` for Nix version older than 1.9.
> +

```suggestion
```
