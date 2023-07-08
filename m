From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: Fix build instructions
Date: Sat, 08 Jul 2023 20:49:36 +0000
Message-ID: <242326.rc1257354476@nixpkgs.nixlore.dev>
In-Reply-To: <242326.rc1257340072@nixpkgs.nixlore.dev>
References: <242326@nixpkgs.nixlore.dev> <242326.rc1257340072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242326#discussion_r1257354476
X-GitHub-Login: roberth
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

`nix-build ./doc` wouldn't work where the file is located, so there's some ambiguity, but none that isn't easily resolved by inference. I guess that's where we draw the line then?
