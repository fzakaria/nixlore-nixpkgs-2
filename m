From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 18:53:45 +0000
Message-ID: <216051.rc1111301278@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111266776@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111266776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111301278
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
> @@ -0,0 +1,225 @@
> [...]
> +
> +## Importing from Quicklisp {#lisp-importing-from-quicklisp}
> +
> +### The `ql-import` script {#lisp-ql-import}
> +
> +There is a Common Lisp program in the `import` directory, which downloads the
> +`systems.txt` and `releases.txt` files from `quicklisp.org` and creates a Nix
> +expression with package definitions in a file called `imported.nix`.

Yeah, it's more like on the timescale of a few years than of a few releases that weird versions are sometimes seen (maybe never again in the future if we are lucky…)

If it is a replacement, it needs to at least document that unlike the previous approaches it currently does trust the upstream. I guess if it's needed again, the dependency extraction code could be ported over.
