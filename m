From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Thu, 12 Oct 2023 15:43:33 +0000
Message-ID: <242318.rc1357024602@nixpkgs.nixlore.dev>
In-Reply-To: <242318.rc1257345850@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.rc1257345850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1357024602
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -1,26 +1,66 @@
> [...]
>      ```
>      nix-repl> fix f
>      { bar = "bar"; foo = "foo"; foobar = "foobar"; }
>      ```
>  
> -    Type: fix :: (a -> a) -> a
> +    This example did not _need_ `fix`, and arguably it shouldn't be used in such an example.
> +    However, `fix` is useful when your `f` is a parameter, or when it is constructed from higher order functions.

We now refer to `extends` as a use case.
