From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 08:49:53 +0000
Message-ID: <175649.rc1044218036@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044218036
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -990,6 +990,22 @@ Convenience function for `makeWrapper` that replaces `<\executable\>` with a wra
> 
>  If you will apply it multiple times, it will overwrite the wrapper file and you will end up with double wrapping, which should be avoided.
> 
> +### `prependToVar` \<variableToPrependTo\> \<elements\> {#fun-prependToVar}
> +
> +Prepends elements to a variable. For example:

This may look lite nit picking, but since reference documentation is never really read but only skimmed, it's better to offer the least visual noise and predictable structure. We don't have a fully consistent pattern yet (we sometimes see `#### Examples`, and I don't mind the details too much as long as it's roughly the same everywhere. Someone will pick this up if it annoys them too much... ;)


```suggestion
Prepend elements to a variable, separated by spaces.

Example:
