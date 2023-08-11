From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [wip] create maintainers/categories-set.nix
Date: Fri, 11 Aug 2023 15:30:14 +0000
Message-ID: <230439.rc1291510505@nixpkgs.nixlore.dev>
In-Reply-To: <230439.rc1278619048@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev> <230439.rc1278619048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439#discussion_r1291510505
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -244,6 +244,10 @@ Unfree package that cannot be redistributed. You can build it yourself, but you
>  
>  This package supplies unfree, redistributable firmware. This is a separate value from `unfree-redistributable` because not everybody cares whether firmware is free.
>  
> +## Categories {#sec-meta-categories}
> +
> +The categories of the package. A list of attributes from the attribute set defined in [`nixpkgs/lib/categories-set.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/categories-set.nix).

Some sections are titled with _exact_ (including capitalisation) name of the meta attribute. Some sections include the full name in the text near the beginning. Some do both.

The proposed section here does neither, thus my suggestion to add `meta.categories` into the text of the section.
