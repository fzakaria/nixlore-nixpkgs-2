From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Wed, 11 Oct 2023 18:57:19 +0000
Message-ID: <240531.rc1355613902@nixpkgs.nixlore.dev>
In-Reply-To: <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1355613902
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +:::
> +
>  ## Introduction {#module-system-introduction}
>  
>  The module system is a language for handling configuration, implemented as a Nix library.
>  
> -Compared to plain Nix, it adds documentation, type checking and composition or extensibility.
> +It was historically known as the NixOS module system.

```suggestion
It was formerly known as the NixOS module system, but has been renamed to simply "the module system" to reflect the fact that it can be used to produce any kind of configuration.
```
