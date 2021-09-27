From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Mon, 27 Sep 2021 20:09:17 +0000
Message-ID: <136909.rc717008836@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r717008836
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -38,9 +38,16 @@ The function `mkOption` accepts the following arguments.
> [...]
> +    in the manual. Useful if the default value is a function, or depends
> +    on other values or packages.
> +
>  `example`
>  
> -:   An example value that will be shown in the NixOS manual.
> +:   An example value that will be shown in the NixOS manual. Use the
> +    `literalExample` function if the value should be rendered verbatim.

```suggestion
    `literalExample` function if the value should be rendered verbatim. In this case the string contents should form a valid expression in the Nix language.
```
