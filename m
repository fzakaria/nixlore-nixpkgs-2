From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Convert contributing/* to markdown
Date: Fri, 23 Apr 2021 05:20:51 +0000
Message-ID: <120298.rc618944346@nixpkgs.nixlore.dev>
In-Reply-To: <120298.rc618940511@nixpkgs.nixlore.dev>
References: <120298@nixpkgs.nixlore.dev> <120298.rc618940511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120298#discussion_r618944346
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/quick-start.chapter.md b/doc/contributing/quick-start.chapter.md
> @@ -0,0 +1,77 @@
> [...]
> +1. Checkout the Nixpkgs source tree:
> +
> +   ```ShellSession
> +   $ git clone https://github.com/NixOS/nixpkgs
> +   $ cd nixpkgs
> +   ```
> +
> +2. Find a good place in the Nixpkgs tree to add the Nix expression for your package. For instance, a library package typically goes into `pkgs/development/libraries/pkgname`, while a web browser goes into `pkgs/applications/networking/browsers/pkgname`. See <xref linkend="sec-organisation" /> for some hints on the tree organisation. Create a directory for your package, e.g.

I guess this is equivalent to `See [Section 18.3, “File naming and organisation”](#sec-organisation) for some hints...`, by using `xref` we can always get the right section title, other files like [`multiple-output.chapter.md`](https://raw.githubusercontent.com/NixOS/nixpkgs/master/doc/stdenv/multiple-output.chapter.md) and [`stdenv.chapter.md`](https://raw.githubusercontent.com/NixOS/nixpkgs/master/doc/stdenv/stdenv.chapter.md) also use `xref`.
