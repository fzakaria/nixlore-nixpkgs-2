From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Fri, 22 Jul 2022 22:27:33 +0000
Message-ID: <182513.rc928025199@nixpkgs.nixlore.dev>
In-Reply-To: <182513.patch.0f45ce6e777e@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev> <182513.patch.0f45ce6e777e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#discussion_r928025199
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -731,6 +731,14 @@ If set, files in `$out/sbin` are not moved to `$out/bin`. By default, they are.
>  
>  List of directories to search for libraries and executables from which *all* symbols should be stripped. By default, it’s empty. Stripping all symbols is risky, since it may remove not just debug symbols but also ELF information necessary for normal execution.
>  
> +##### `stripAllListHost` {#var-stdenv-stripAllListHost}
> +
> +Like `stripAllLis`, but only applies to packages’ host platform. Useful when supporting cross compilation, but otherwise feel free to ignore.

```suggestion
Like `stripAllList`, but only applies to packages’ host platform. Useful when supporting cross compilation, but otherwise feel free to ignore.
```
