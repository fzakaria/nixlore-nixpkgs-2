From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sat, 22 May 2021 11:07:17 +0000
Message-ID: <123986.rc637389775@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.e7cd28b70f2e@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.e7cd28b70f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637389775
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mparser/default.nix b/pkgs/development/ocaml-modules/mparser/default.nix
> @@ -1,24 +1,21 @@
> [...]
>  
>    meta = {
>      description = "A simple monadic parser combinator OCaml library";
>      license = lib.licenses.lgpl21Plus;
> -    homepage = "https://github.com/cakeplus/mparser";
> +    homepage = "https://github.com/murmour/mparser";
>      maintainers = [ lib.maintainers.vbgl ];
>      inherit (ocaml.meta) platforms;

Unnecessary for `buildDunePackage`.

```suggestion
```
