From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add org grammar
Date: Mon, 15 Nov 2021 20:59:13 +0000
Message-ID: <145940.c969315022@nixpkgs.nixlore.dev>
In-Reply-To: <145940@nixpkgs.nixlore.dev>
References: <145940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145940#issuecomment-969315022
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvim-treesitter/nvim expects a parser with the filetype as name IIRC so you may need to check the installed shared library has the correct name.
maybe check pkgs/development/tools/parsing/tree-sitter/default.nix  `location = if grammar ? location then grammar.location else null;` ?
