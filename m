From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 17:50:21 +0000
Message-ID: <216051.rc1111292530@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111266700@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111266700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111292530
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
> @@ -0,0 +1,225 @@
> [...]
> +to query the dependency graphs using SQL, if you're interested.
> +
> +### Choosing a Quicklisp release {#lisp-choosing-a-quicklisp-release}
> +
> +Quicklisp release URL is configured in the `import/main.lisp` file.
> +
> +Change the `:dist-url` keyword argument to `make-instance 'quicklisp-repository`
> +before running `ql-import.lisp` to upgrade to a newer release.

It feels more like «one way or another»: checksummed version choice available for Nix introspection looks natural, pick-version-trust-upstream looks also natural for a task like that, if «latest» is an option (where checksumming won't really give you much). Something in-between looks like having benefits of neither side…
