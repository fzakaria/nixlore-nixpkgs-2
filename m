From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-markdown: replace ikatyang parser with MDeiml parser, tree-sitter-*: update all
Date: Sun, 23 Jan 2022 05:42:18 +0000
Message-ID: <154767.c1019418043@nixpkgs.nixlore.dev>
In-Reply-To: <154767@nixpkgs.nixlore.dev>
References: <154767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154767#issuecomment-1019418043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 154767` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- difftastic: plain log <https://termbin.com/0a7y>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/0824f192ccb063873ac5f87ab9d42422/raw/index.html>

29 packages built:

- tree-sitter-grammars.tree-sitter-c-sharp
- tree-sitter-grammars.tree-sitter-cpp
- tree-sitter-grammars.tree-sitter-cuda
- tree-sitter-grammars.tree-sitter-elixir
- tree-sitter-grammars.tree-sitter-elm
- tree-sitter-grammars.tree-sitter-embedded-template
- tree-sitter-grammars.tree-sitter-go
- tree-sitter-grammars.tree-sitter-haskell
- tree-sitter-grammars.tree-sitter-heex
- tree-sitter-grammars.tree-sitter-java
- tree-sitter-grammars.tree-sitter-latex
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-norg
- tree-sitter-grammars.tree-sitter-org
- tree-sitter-grammars.tree-sitter-perl
- tree-sitter-grammars.tree-sitter-query
- tree-sitter-grammars.tree-sitter-r
- tree-sitter-grammars.tree-sitter-regex
- tree-sitter-grammars.tree-sitter-rst
- tree-sitter-grammars.tree-sitter-ruby
- tree-sitter-grammars.tree-sitter-rust
- tree-sitter-grammars.tree-sitter-supercollider
- tree-sitter-grammars.tree-sitter-swift
- tree-sitter-grammars.tree-sitter-tlaplus
- tree-sitter-grammars.tree-sitter-tsx
- tree-sitter-grammars.tree-sitter-typescript
- tree-sitter-grammars.tree-sitter-vim
- tree-sitter-grammars.tree-sitter-zig

---

The tree-sitter-grammars.tree-sitter-haskell update breaks difftastic because the parser was ported to C from CC.
