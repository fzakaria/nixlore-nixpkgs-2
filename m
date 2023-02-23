From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: tree-sitter-smali: init at v0.0.2
Date: Thu, 23 Feb 2023 04:13:58 +0000
Message-ID: <217788.c1441195373@nixpkgs.nixlore.dev>
In-Reply-To: <217788@nixpkgs.nixlore.dev>
References: <217788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217788#issuecomment-1441195373
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#217799, upstream seems to be using a different [repository](https://git.sr.ht/~yotam/tree-sitter-smali) which is probably why CI was previously failing:

> ..gin-nvim-treesitter-2023-02-19/scripts/check-queries.lua:96: smali (highlights): ...ed-0.8.3/share/nvim/runtime/lua/vim/treesitter/query.lua:219: query: invalid node type at position 120 for language smali
