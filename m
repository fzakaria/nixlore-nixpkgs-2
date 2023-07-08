From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: Fix build instructions
Date: Sat, 08 Jul 2023 20:55:39 +0000
Message-ID: <242326.rc1257355047@nixpkgs.nixlore.dev>
In-Reply-To: <242326.rc1257340072@nixpkgs.nixlore.dev>
References: <242326@nixpkgs.nixlore.dev> <242326.rc1257340072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242326#discussion_r1257355047
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -2,26 +2,13 @@
> [...]
> -You can quickly check your edits with `make`:
> +You can check your edits with `nix-build`:
>  
>  ```ShellSession
> -$ cd /path/to/nixpkgs/doc
> -$ nix-shell
> -[nix-shell]$ make
> +[nixpkgs]$ nix-build ./doc

I would say only use detailed prompt when there is a need to distinguish or indicate different that the environment is somehow different (e.g. when dealing with multiple prompts like we were doing previously).
