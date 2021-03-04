From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add tree-sitter parsers
Date: Thu, 04 Mar 2021 18:21:55 +0000
Message-ID: <115071.c790827081@nixpkgs.nixlore.dev>
In-Reply-To: <115071@nixpkgs.nixlore.dev>
References: <115071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115071#issuecomment-790827081
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto what about moving this to home-manager, and add a new option to the neovim module? something like `neovim.treesitter-grammars = pkgs.tree-sitter.allGrammars`. You could then add only the grammars you need.
How do you manage the grammars? with nix or manually?
