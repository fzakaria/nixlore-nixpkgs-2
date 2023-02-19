From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Sun, 19 Feb 2023 20:19:57 +0000
Message-ID: <217216.c1436083862@nixpkgs.nixlore.dev>
In-Reply-To: <217216@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#issuecomment-1436083862
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * why is the wrapper called tree-sitter-wrapper instead of tree-sitter ?
> * this needs documentation
> * I'm trying to use the tags feature that you cite in motivation on a nix file and this fails:
> 
> ```
> /nix/store/x02kmfg127iy5sfxrkwkdfrybj6b40bq-tree-sitter-wrapper/bin/tree-sitter-wrapper tags test.nix
> No tags config found for path "test.nix"
> ```
> 
> am I holding it wrong?

The nix grammar doesn't implement tags, but you can use it to get a parse tree with `tree-sitter-wrapper parse ./flake.nix`.

Where would you suggest this be documented?
