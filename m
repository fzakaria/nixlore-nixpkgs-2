From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Sat, 08 Jul 2023 20:02:36 +0000
Message-ID: <242318.rc1257345850@nixpkgs.nixlore.dev>
In-Reply-To: <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1257345850
X-GitHub-Login: tjni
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

To me, this is an area that can be expanded. To this point, the only example in my mind is the `rec` attribute set, so `f` just seems like another way to represent that. It feels like I could pass such an attribute set as a parameter or perhaps construct one from higher order functions without having to pass through `fix`.
