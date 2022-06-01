From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tree-sitter grammars
Date: Wed, 01 Jun 2022 12:04:24 +0000
Message-ID: <174740.c1143519665@nixpkgs.nixlore.dev>
In-Reply-To: <174740@nixpkgs.nixlore.dev>
References: <174740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174740#issuecomment-1143519665
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny thing about the nix grammar, I went ahead and updated the Nix tree-sitter queries in nvim-treesitter (https://github.com/nvim-treesitter/nvim-treesitter/pull/2957) because I saw that it got updated, but I didn't see that on the nixpkgs side, people reverted the grammar update, so the Nix grammar and nvim-treesitter queries are out of sync again... (I think we really ought to sync ourselves with [the upstream lock file](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/lockfile.json)).

Can you update the Nix grammar again?
