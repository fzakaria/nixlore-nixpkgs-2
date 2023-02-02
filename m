From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `replicate`
Date: Thu, 02 Feb 2023 14:45:29 +0000
Message-ID: <206611.rc1094626263@nixpkgs.nixlore.dev>
In-Reply-To: <206611.patch.7c4abbf80e14@nixpkgs.nixlore.dev>
References: <206611@nixpkgs.nixlore.dev> <206611.patch.7c4abbf80e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206611#discussion_r1094626263
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -303,6 +303,18 @@ rec {
>      else
>        genList (n: first + n) (last - first + 1);
>  
> +  /* Return a list with `n` copies of an element.
> +
> +    Type: int -> a -> [a]

```suggestion
    Type: replicate :: int -> a -> [a]
```

This is the convention used for most functions
