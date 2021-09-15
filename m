From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: add rydesun/tree-sitter-dot and update grammars
Date: Wed, 15 Sep 2021 16:49:43 +0000
Message-ID: <137955.c920191154@nixpkgs.nixlore.dev>
In-Reply-To: <137955@nixpkgs.nixlore.dev>
References: <137955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137955#issuecomment-920191154
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like tree-sitter-fennel got breaking changes to its queries and it got merged into nvim-treesitter master (https://github.com/nvim-treesitter/nvim-treesitter/pull/1799), but it wasn't synced to 0.5-compat branch and wasn't updated in nixpkgs, maybe we shouldn't include the fennel update for now?
