From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 19 Feb 2021 16:54:35 +0000
Message-ID: <113661.rc579329861@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r579329861
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -200,6 +200,25 @@ rec {
> [...]
> +     and a list instead of a string.
> +
> +     Type: splitList :: (a -> bool) -> [a] -> [ (a | [a]) ]
> +
> +     Example:
> +       splitList (x: x == "x") [ "y" "x" "z" "t" ]
> +       => [ [ "y" ] "x" [ "z" "t" ] ]
> +  */

can you document what happens when no element or several contiguous elements satisfy the predicate ?
