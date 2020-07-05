From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Sun, 05 Jul 2020 23:04:18 +0000
Message-ID: <91656.c653950233@nixpkgs.nixlore.dev>
In-Reply-To: <91656@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#issuecomment-653950233
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I had missed another dependency of completion-treesitter.

@teto your requested plugin breaks my system config (it looks like maybe vimplugins tests that vim can startup properly?) When I point at this commit, it works. Maybe you can file an issue/pr on `lsp-status.nvim` for this? I don't quite have context, or time to test this outside of nixpkgs. https://github.com/colemickens/lsp-status.nvim/commit/3982991cdf72897ed047f5fd2197108751cb7dbe

I'm going to back out the `lsp-status-nvim` commit and push what works.
