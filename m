From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 18:41:33 +0000
Message-ID: <216051.rc1111299545@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111266776@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111266776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111299545
X-GitHub-Login: Uthar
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

We had a different experience. I haven't seen any breakage in 3 last releases. Though it doesn't mean a future release won't break things. Do you think this is a show-stopper for this patch?
