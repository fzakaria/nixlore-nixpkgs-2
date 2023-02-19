From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 14:40:03 +0000
Message-ID: <216051.rc1111250197@nixpkgs.nixlore.dev>
In-Reply-To: <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111250197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
> @@ -0,0 +1,225 @@
> [...]
> +- `pkgfn`:
> +
> +A function of one argument that takes an attribute set (containing all the Lisp
> +packages imported from Quicklisp and declared manually) and returns a list.
> +
> +### Return value {#lisp-building-a-lisp-with-return-value}
> +
> +A lisp derivation that knows how to load some packages with `asdf:load-system`.

I don't think it makes sense to use headlines here. Paragraphs should be enough and improve reading.
