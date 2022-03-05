From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: improve wording in "Options Types" and "Option Declarations"
Date: Sat, 05 Mar 2022 12:55:16 +0000
Message-ID: <162814.rc820097609@nixpkgs.nixlore.dev>
In-Reply-To: <162814.patch.4f9732ea04ea@nixpkgs.nixlore.dev>
References: <162814@nixpkgs.nixlore.dev> <162814.patch.4f9732ea04ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162814#discussion_r820097609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -16,9 +16,9 @@ merging is handled.
> [...]
>  `types.path`
>  
> -:   A filesystem path, defined as anything that when coerced to a string
> -    starts with a slash. Even if derivations can be considered as path,
> -    the more specific `types.package` should be preferred.
> +:   A filesystem path, defined as anything that, when coerced to a
> +    string, starts with a slash. Even if derivations can be considered
> +    as paths, the more specific `types.package` should be preferred.

I'd even go further with this and write
> ...anything that starts with a slash when coerced to a string.
