From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix outdated contributing to documentation
Date: Wed, 05 Jul 2023 13:14:51 +0000
Message-ID: <241656.rc1253093490@nixpkgs.nixlore.dev>
In-Reply-To: <241656.rc1253036254@nixpkgs.nixlore.dev>
References: <241656@nixpkgs.nixlore.dev> <241656.rc1253036254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241656#discussion_r1253093490
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -1,23 +1,12 @@
> [...]
>  
>  After making modifications to the manual, it's important to build it before committing. You can do that as follows:
>  
>  ```ShellSession
>  $ cd /path/to/nixpkgs/doc
>  $ nix-shell
> -[nix-shell]$ make clean
>  [nix-shell]$ nix-build .

yes, that's the intention. the in-tree builds have been removed because they're impure and no longer needed to keep the manual build time low.
