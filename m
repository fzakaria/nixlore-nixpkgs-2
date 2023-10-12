From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 12 Oct 2023 14:05:52 +0000
Message-ID: <240531.rc1356885090@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1349921480@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1349921480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1356885090
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
>  
> -::: {.note}
> -This chapter is new and not complete yet. For a gentle introduction to the module system, in the context of NixOS, see [Writing NixOS Modules](https://nixos.org/manual/nixos/unstable/index.html#sec-writing-modules) in the NixOS manual.
> -:::
> +Its purpose is to "extend" the Nix language with
> +
> +- **dynamic type checking** to find mistakes early on, improving error messages;
> +- **documentation**, so that each option has a description, conveniently located in the file that declares it

It’s the beginning of the introduction, it’s probably fine to just call it a “configuration option” since we’ve already mentioned that modules are for configuration.
