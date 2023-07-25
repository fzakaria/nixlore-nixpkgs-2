From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: update build instructions after nrd
Date: Tue, 25 Jul 2023 12:22:10 +0000
Message-ID: <245358.rc1273449203@nixpkgs.nixlore.dev>
In-Reply-To: <245358.patch.35471bd13402@nixpkgs.nixlore.dev>
References: <245358@nixpkgs.nixlore.dev> <245358.patch.35471bd13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245358#discussion_r1273449203
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -1,24 +1,11 @@
> [...]
> -After making modifications to the manual, it's important to build it before committing. You can do that as follows:
> -
> -```ShellSession
> -$ cd /path/to/nixpkgs/doc
> -$ nix-shell
> -[nix-shell]$ make clean
> -[nix-shell]$ nix-build .
> +$ nix-build doc

it's not entirely clear in which directory to run this, considering that the previous sentence says that `doc` is the root of the docs tree.
```suggestion
$ cd /path/to/nixpkgs
$ nix-build doc
```
