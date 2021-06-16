From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Wed, 16 Jun 2021 12:39:27 +0000
Message-ID: <108063.rc652647641@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc652641480@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc652641480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r652647641
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -171,15 +187,12 @@ rec {
> [...]
>         => { foo = {}; }
> +
> +     Type:
> +       filterAttrsRecursive :: (String -> Any -> Bool) -> AttrSet -> AttrSet
>    */
>    filterAttrsRecursive =
> -    /*
> -String -> Any -> Bool

I'm leaving that out on purpose because the formatting is bad. The type is still captured by the overall type signature.
