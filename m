From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:40:51 +0000
Message-ID: <126213.rc1043751765@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043751765
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -602,44 +803,120 @@ rec {
> [...]
>    /* Undo the effect of recurseIntoAttrs.
> +
> +     Type:
> +       recurseIntoAttrs :: AttrSet -> AttrSet
>     */
>    dontRecurseIntoAttrs =
> -    attrs: attrs // { recurseForDerivations = false; };
> +    # An attribute set make sure not to scan for derivations.

```suggestion
    # An attribute set to not scan for derivations.
```
