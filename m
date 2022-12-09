From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 08:54:22 +0000
Message-ID: <175649.rc1044221719@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044221719
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -990,6 +990,22 @@ Convenience function for `makeWrapper` that replaces `<\executable\>` with a wra
> [...]
> +                            --enable-foo
> +echo $configureFlags
> +--disable-dependency-tracking --enable-foo --disable-static
> +```
> +
> +### `appendToVar` \<variableToAppendTo\> \<elements\> {#fun-appendToVar}
> +
> +Like `prependToVar` but appends.

Please make a full description and example. One could think, the other one is right next to it, but the reader may have jumped to this section through an anchor link and never seen that. They'd have to scroll around or search the page to find it without a link. All the relevant information should be visible at a glance without additional actions (especially without gathering more context!) by the reader, even if it may appear slightly redundant.
