From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Sun, 05 Jul 2020 22:21:51 +0000
Message-ID: <91656.c653946250@nixpkgs.nixlore.dev>
In-Reply-To: <91656@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#issuecomment-653946250
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Sure, I've redone the PR with `lsp-status.nvim` included as well.

Also, I was able to use `-p 16` to redo this, which was 16 times faster than can be achieved without `GITHUB_API_TOKEN`.
