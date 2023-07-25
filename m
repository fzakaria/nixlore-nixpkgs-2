From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: update build instructions after nrd
Date: Tue, 25 Jul 2023 13:26:39 +0000
Message-ID: <245358.rc1273544830@nixpkgs.nixlore.dev>
In-Reply-To: <245358.rc1273449203@nixpkgs.nixlore.dev>
References: <245358@nixpkgs.nixlore.dev> <245358.rc1273449203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245358#discussion_r1273544830
X-GitHub-Login: asymmetric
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

Done
