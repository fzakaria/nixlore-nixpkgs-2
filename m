From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Mon, 09 Oct 2023 07:03:59 +0000
Message-ID: <240531.rc1349922347@nixpkgs.nixlore.dev>
In-Reply-To: <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1349922347
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> -::: {.note}
> -This chapter is new and not complete yet. For a gentle introduction to the module system, in the context of NixOS, see [Writing NixOS Modules](https://nixos.org/manual/nixos/unstable/index.html#sec-writing-modules) in the NixOS manual.
> -:::
> +Its purpose is to "extend" the Nix language with
> +
> +- **dynamic type checking** to find mistakes early on, improving error messages;
> +- **documentation**, so that each option has a description, conveniently located in the file that declares it
> +- **modularity** or **aspect oriented programming**: separate files can all contribute to the same option.

I think I agree with @fricklerhandwerk that some of the terminology is a bit overkill, e.g. here:

```suggestion
- **modularity**: separate files can all contribute to the same option.
```
