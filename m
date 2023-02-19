From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Sun, 19 Feb 2023 20:33:37 +0000
Message-ID: <217216.c1436086520@nixpkgs.nixlore.dev>
In-Reply-To: <217216@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#issuecomment-1436086520
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nix grammar doesn't implement tags, but you can use it to get a parse tree with tree-sitter-wrapper parse ./flake.nix.

thank you. I tried with python and it goes further:
```
$  /nix/store/x02kmfg127iy5sfxrkwkdfrybj6b40bq-tree-sitter-wrapper/bin/tree-sitter-wrapper tags replace.py 
Failed to execute C compiler

Caused by:
    No such file or directory (os error 2)
```
Is there no way to have it use the already compiled grammar? I wonder if we could ask that upstream, if it's impossible.

---

about documentation, I thought withGrammar was documented, but it's only the case for the nvim-treesitter plugin, not treesitter itself. But I think treesitter is becoming complex enough, so some documentation is warranted, either as new section in the nixpkgs manual, or at least in meta.longDescription.
