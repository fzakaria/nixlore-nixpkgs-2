From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sat, 05 Nov 2022 17:22:35 +0000
Message-ID: <198606.c1304595012@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1304595012
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda The tree-sitter packaging was not intended to be called from outside, especially build-grammar.nix does not have a stable interface.

What is the reason we need two different lists of tree sitter grammars in nixpkgs? I don’t quite follow this:

>  this is because nvim-treesitter has their own lock file that might be incompatible with the tree-sitter plugins packaged in nixpkgs.

In what way are the incompatible? Does it depend on an older version of tree-sitter?
