From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sun, 12 Jun 2022 09:37:08 +0000
Message-ID: <176146.rc895143600@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r895143600
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -56,7 +56,14 @@ The function `mkOption` accepts the following arguments.
>  `description`
>  
>  :   A textual description of the option, in DocBook format, that will be
> -    included in the NixOS manual.
> +    included in the NixOS manual. During the migration process from DocBook
> +    to CommonMark the description may also be written in CommonMark, but has
> +    to be wrapped in `lib.mdDoc` to differentiate it from DocBook. See
> +    the nixpkgs manual for [the list of CommonMark extensionds](

```suggestion
    the nixpkgs manual for [the list of CommonMark extensions](
```
