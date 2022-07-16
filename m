From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Update grammars and add markdown-inline
Date: Sat, 16 Jul 2022 23:43:23 +0000
Message-ID: <181195.c1186339042@nixpkgs.nixlore.dev>
In-Reply-To: <181195@nixpkgs.nixlore.dev>
References: <181195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181195#issuecomment-1186339042
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems not all parsers are present in this nix package. We should probably write a script or something to automatically retrieve the list from here: https://github.com/nvim-treesitter/nvim-treesitter/blob/master/lua/nvim-treesitter/parsers.lua and make it match with the lock file here https://github.com/nvim-treesitter/nvim-treesitter/blob/master/lockfile.json so that we always use the correct parsers for a given tree-sitter rev.

I could work on this but I might need support as I'm quite new to the nix environment.
