From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Mon, 25 Jan 2021 08:39:32 +0000
Message-ID: <110742.rc563542905@nixpkgs.nixlore.dev>
In-Reply-To: <110742.rc563540874@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev> <110742.rc563540874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#discussion_r563542905
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -245,22 +245,20 @@ runTests {
> [...]
> -      # fold with non-associative operator
> +      # foldr with non-associative operator
>        nonAssoc = f builtins.sub;
>      in {
>        expr = {
>          assocRight = assoc foldr;
> -        # right fold with assoc operator is same as left fold
> +        # right foldr with assoc operator is same as left fold

Thanks.
