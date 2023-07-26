From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: update build instructions after nrd
Date: Wed, 26 Jul 2023 16:05:05 +0000
Message-ID: <245358.rc1275193206@nixpkgs.nixlore.dev>
In-Reply-To: <245358.patch.35471bd13402@nixpkgs.nixlore.dev>
References: <245358@nixpkgs.nixlore.dev> <245358.patch.35471bd13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245358#discussion_r1275193206
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -1,24 +1,12 @@
> [...]
> -$ cd /path/to/nixpkgs/doc
> -$ nix-shell
> -[nix-shell]$ make
> -```
> -
> -If you experience problems, run `make debug` to help understand the docbook errors.
> -
> -After making modifications to the manual, it's important to build it before committing. You can do that as follows:

just notice that this message went away. not sure how necessary it is anymore since markdown literally does not have a concept of invalid syntax (and egregious nrd-extension errors would be caught by CI).
