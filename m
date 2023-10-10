From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.attrsToList: add function
Date: Tue, 10 Oct 2023 07:46:41 +0000
Message-ID: <254452.rc1351747419@nixpkgs.nixlore.dev>
In-Reply-To: <254452.rc1350894578@nixpkgs.nixlore.dev>
References: <254452@nixpkgs.nixlore.dev> <254452.rc1350894578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254452#discussion_r1351747419
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -542,6 +542,25 @@ rec {
> [...]
> +     Example:
> +       attrsToList {foo=1; bar="asdf";}
> +       => [ { name = "bar"; value = "asdf"; } { name = "foo"; value = 1; } ]
> +
> +     Type:
> +       attrsToList :: AttrSet -> [ { name:: String; value :: Any; }]
> +
> +  */

Thanks for the better docs. I still have to get adjusted to Myst-flavoured markdown.
