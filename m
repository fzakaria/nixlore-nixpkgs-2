From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Sat, 08 Jul 2023 20:15:21 +0000
Message-ID: <242318.rc1257348391@nixpkgs.nixlore.dev>
In-Reply-To: <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1257348391
X-GitHub-Login: fricklerhandwerk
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

I can only guess at what this means. Is it when `f` is a parameter in a scope where we want to evaluate a recursive attrset and therefore we want to abstract over that? (And still why would we do it that way instead of defining a rec set?) What would `f` constructed from higher order functions look like? Please make an example for each.
