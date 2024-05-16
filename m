From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Thu, 16 May 2024 05:21:14 +0000
Message-ID: <254790.rc1602633975@nixpkgs.nixlore.dev>
In-Reply-To: <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r1602633975
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -213,6 +213,57 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
> [...]
> +config.mod = {
> +  someA = {
> +    type = "a";
> +    foo = 123;
> +  };
> +  someB = {
> +    type = "b";
> +    foo = 456;

```suggestion
    bar = 456;
```
