From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter update script: Gitlab support
Date: Wed, 17 Dec 2025 18:59:13 +0000
Message-ID: <199566.c3666739945@nixpkgs.nixlore.dev>
In-Reply-To: <199566@nixpkgs.nixlore.dev>
References: <199566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199566#issuecomment-3666739945
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tree-sitter-json grammar (including the version we have it pinned to) supports comments now and has for a bit.

Ref: https://github.com/nvim-treesitter/nvim-treesitter/pull/8316, https://github.com/tree-sitter/tree-sitter-json/blob/001c28d7a29832b06b0e831ec77845553c89b56d/grammar.js#L94-L100, https://github.com/tree-sitter/tree-sitter-json/commit/124edff33adfa209247c03119285feec8c4aca43

---

Closing as the JSONC part is also no longer necessary.
