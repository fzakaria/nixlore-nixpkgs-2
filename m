From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimize mentions of nix-env -i without -A in nixpkgs manual
Date: Sat, 18 Dec 2021 16:43:53 +0000
Message-ID: <145103.rc771843120@nixpkgs.nixlore.dev>
In-Reply-To: <145103.patch.a15fbab8e9dc@nixpkgs.nixlore.dev>
References: <145103@nixpkgs.nixlore.dev> <145103.patch.a15fbab8e9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145103#discussion_r771843120
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
> @@ -24,18 +24,10 @@ You can test building an Octave package as follows:
> [...]
> -```
> -
> -Although, you can also install it using the attribute name:
> +To install it with `nix-env`, run this command from the root of the repository:
>  
>  ```ShellSession
> -$ nix-env -i -A octavePackages.symbolic
> +$ nix-env -iA octavePackages.symbolic

Add `-f.` ?  That's what you seem to mean, by the comment above.

EDIT: and the same in the directly following hunk (perl).
