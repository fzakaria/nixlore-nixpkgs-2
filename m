From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 17:48:42 +0000
Message-ID: <216051.rc1111292347@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111266776@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111266776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111292347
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

I think it's the other dimension: the current do-not-trust-QL-upstream-completely system was implemented after some _versions_ of Quicklisp metadata broke _a lot_ of packages.
