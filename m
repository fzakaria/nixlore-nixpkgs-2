From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 13:43:45 +0000
Message-ID: <175649.rc1044466529@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044466529
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -990,6 +990,22 @@ Convenience function for `makeWrapper` that replaces `<\executable\>` with a wra
> [...]
> +configureFlags="--disable-static"
> +prependToVar configureFlags --disable-dependency-tracking \
> +                            --enable-foo
> +echo $configureFlags
> +--disable-dependency-tracking --enable-foo --disable-static
> +```
> +
> +### `appendToVar` \<variableToAppendTo\> \<elements\> {#fun-appendToVar}

```suggestion
### `appendToVar` \<variableName\> \<elements...\> {#fun-appendToVar}
```
