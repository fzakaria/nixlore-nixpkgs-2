From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: update
Date: Fri, 03 Feb 2023 19:59:44 +0000
Message-ID: <214352.c1416340420@nixpkgs.nixlore.dev>
In-Reply-To: <214352@nixpkgs.nixlore.dev>
References: <214352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214352#issuecomment-1416340420
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @foolnotion please use grammars from `nvim-treesitter` instead, these should be more compatible
> 
> ```nix
> {
>   plugin = (nvim-treesitter.withPlugins (ps:
>     with ps; [
>       c
>       cmake
>       cpp
>       latex
>       lua
>       python
>     ]));
> }
> ```

@figsoda, thanks, using the grammars as you suggested resulted in a functional experience. I guess this PR can be closed then.
