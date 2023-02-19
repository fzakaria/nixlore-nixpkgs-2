From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 17:03:00 +0000
Message-ID: <216051.rc1111279126@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111266700@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111266700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111279126
X-GitHub-Login: Uthar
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

correct,
Do you think there should be checksumming  and auto update mechanism? It would be easy to add
