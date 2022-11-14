From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Mon, 14 Nov 2022 14:34:03 +0000
Message-ID: <189318.rc1021616815@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc1020403976@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc1020403976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r1021616815
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -44,26 +44,23 @@ The function `mkOption` accepts the following arguments.
> [...]
>  `description`
>  
> -:   A textual description of the option, in DocBook format, that will be
> +:   A textual description of the option, in [Nixpkgs-flavored Markdown](
> +    https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format, that will be
>      included in the NixOS manual. During the migration process from DocBook
> -    to CommonMark the description may also be written in CommonMark, but has
> -    to be wrapped in `lib.mdDoc` to differentiate it from DocBook. See

 #201187
