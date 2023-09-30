From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update vim plugins
Date: Sat, 30 Sep 2023 11:59:54 +0000
Message-ID: <257125.c1741750157@nixpkgs.nixlore.dev>
In-Reply-To: <257125@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125#issuecomment-1741750157
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved the hash issue, however when running the review command locally I get a bunch of `collision between` warnings and an error that a directory can't be created, but that I can creaty manually 🤷

Details
```
warning: collision between `/nix/store/dj96r34f338jlfwjzgn5i6zi7h11yp5m-vimplugin-Coqtail-2023-09-17/LICENSE' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/LICENSE'
warning: collision between `/nix/store/dj96r34f338jlfwjzgn5i6zi7h11yp5m-vimplugin-Coqtail-2023-09-17/CHANGELOG.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/CHANGELOG.md'
warning: collision between `/nix/store/dj96r34f338jlfwjzgn5i6zi7h11yp5m-vimplugin-Coqtail-2023-09-17/README.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/README.md'
warning: collision between `/nix/store/dj96r34f338jlfwjzgn5i6zi7h11yp5m-vimplugin-Coqtail-2023-09-17/.gitignore' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/.gitignore'
warning: collision between `/nix/store/5r9yix2c1vnaiapm0wb2idd2gv3aq8c9-vimplugin-LazyVim-2023-09-29/LICENSE' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/LICENSE'
warning: collision between `/nix/store/5r9yix2c1vnaiapm0wb2idd2gv3aq8c9-vimplugin-LazyVim-2023-09-29/CHANGELOG.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/CHANGELOG.md'
............................................................................................
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/README.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/README.md'
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/cliff.toml' and `/nix/store/i9y1qmk597lcmciarfanh09nmvaps22a-vimplugin-barbecue.nvim-2023-09-13/cliff.toml'
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/ISSUE_TEMPLATE.md' and `/nix/store/5l87h8gwpba63v9jq6m8x8k8iyidjxdm-vimplugin-LeaderF-2023-09-25/ISSUE_TEMPLATE.md'
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/.gitignore' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/.gitignore'
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/CONTRIBUTING.md' and `/nix/store/194jmv9qknz6vvkf1icmhh0pqry15ss7-vimplugin-YouCompleteMe-2023-09-27/CONTRIBUTING.md'
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/doc/tags' and `/nix/store/dj96r34f338jlfwjzgn5i6zi7h11yp5m-vimplugin-Coqtail-2023-09-17/doc/tags'
warning: collision between `/nix/store/lrwsw9ysn6q22lm77r5ikbvadvac2d4c-vimplugin-wiki.vim-2023-09-25/.stylua.toml' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/.stylua.toml'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/LICENSE' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/LICENSE'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/CHANGELOG.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/CHANGELOG.md'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/Makefile' and `/nix/store/p2r7xs4fd7r5wci1vd28c15zwldqal5i-vimplugin-SchemaStore.nvim-2023-09-29/Makefile'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/tests/minimal.lua' and `/nix/store/3abbr4437nsmpzw0q92xl3yij7zyh3cl-vimplugin-treesj-2023-09-28/tests/minimal.lua'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/README.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/README.md'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/.gitignore' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/.gitignore'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/.github/workflows/release-please.yml' and `/nix/store/w0xnrdnb2786q996ddf1hzg14lhk1h4f-vimplugin-dropbar.nvim-2023-09-29/.github/workflows/release-please.yml'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/doc/tags' and `/nix/store/dj96r34f338jlfwjzgn5i6zi7h11yp5m-vimplugin-Coqtail-2023-09-17/doc/tags'
warning: collision between `/nix/store/fy2j3wzdgmg8rjxskqri9fgpy4y4hng5-vimplugin-wrapping.nvim-2023-09-23/.stylua.toml' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/.stylua.toml'
warning: collision between `/nix/store/i21fyi7j9r5lgp8mgkn39ykhpy5hg04a-vimplugin-zig.vim-2023-09-27/LICENSE' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/LICENSE'
warning: collision between `/nix/store/i21fyi7j9r5lgp8mgkn39ykhpy5hg04a-vimplugin-zig.vim-2023-09-27/README.md' and `/nix/store/fqr4gqigr913q12cbdlpqbmnwf9hi91n-vimplugin-ChatGPT.nvim-2023-09-14/README.md'
error: cannot create directory `/nix/store/f74r6b4xni1736q8z2khv1cwih3rfzdy-env//examples': No such file or directory at /nix/store/bk0abldd8g29kvncqcjya4225m2mqkzq-builder.pl line 267.

```
