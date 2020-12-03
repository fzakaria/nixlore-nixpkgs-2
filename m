From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: TeX Live to CommonMark
Date: Thu, 03 Dec 2020 05:14:19 +0000
Message-ID: <105270.rc534673910@nixpkgs.nixlore.dev>
In-Reply-To: <105270.rc534308613@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev> <105270.rc534308613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270#discussion_r534673910
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -0,0 +1,128 @@
> [...]
> +  ```
> +
> +- You can list packages e.g. by `nix repl`.
> +
> +  ```ShellSession
> +  $ nix repl
> +  nix-repl> :l <nixpkgs>
> +  nix-repl> texlive.collection-[TAB]

I think that [TAB] is an improvement over that obscure character.
