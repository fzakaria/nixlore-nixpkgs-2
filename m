From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Wed, 08 Mar 2023 14:48:37 +0000
Message-ID: <218776.rc1129557505@nixpkgs.nixlore.dev>
In-Reply-To: <218776.rc1129550826@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.rc1129550826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1129557505
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,66 @@ rec {
> [...]
> +    Like builtins.foldl' but for Attrsets.
> +    Iterates over every nameValuePair in the given AttrSet.
> +    The result can be appended to `acc` which gets finally returned.
> +
> +    Attention:
> +      There is a completely different function
> +      'lib.foldAttrs'
> +      which has a very similiar name, but is very different.

```suggestion
      which has nothing to do with this function, despite the similar name.
```

Less repetitive.
