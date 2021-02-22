From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Mon, 22 Feb 2021 17:19:29 +0000
Message-ID: <113661.rc580433200@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc579329861@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc579329861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r580433200
X-GitHub-Login: CohenCyril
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

OK, I documented this. Please tell me if that suits you.
