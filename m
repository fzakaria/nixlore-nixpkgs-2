From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Thu, 03 Dec 2020 04:43:16 +0000
Message-ID: <105364.rc534664074@nixpkgs.nixlore.dev>
In-Reply-To: <105364.rc534663799@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.rc534663799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r534664074
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,167 @@
> [...]
> +```
> +Add it to your `mkDerivation` invocation.
> +
> +**Q:** My package fails to find `ar`.
> +
> +**A:** Many packages assume that an unprefixed `ar` is available, but Nix doesn't provide one. It only provides a prefixed one, just as it only does for all the other binutils programs. It may be necessary to patch the package to fix the build system to use a prefixed `ar`.
> +
> +**Q:** My package's testsuite needs to run host platform code.

It's silly that some of the questions aren't actually questions, but we can fix that with later content revisions.
