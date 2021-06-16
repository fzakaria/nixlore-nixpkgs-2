From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Wed, 16 Jun 2021 12:31:07 +0000
Message-ID: <108063.rc652641480@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r652641480
X-GitHub-Login: fogti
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

type information is lost when this part of the comment is removed as of now.
