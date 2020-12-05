From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Sat, 05 Dec 2020 05:47:35 +0000
Message-ID: <105364.rc536521003@nixpkgs.nixlore.dev>
In-Reply-To: <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r536521003
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,185 @@
> [...]
> +
> +#### My package fails to find `ar`. {#cross-qa-fails-to-find-ar}
> +Many packages assume that an unprefixed `ar` is available, but Nix doesn't provide one. It only provides a prefixed one, just as it only does for all the other binutils programs. It may be necessary to patch the package to fix the build system to use a prefixed `ar`.
> +
> +####  My package's testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}
> +
> +Add the following to your `mkDerivation` invocation.
> +```

```suggestion
```nix
```
