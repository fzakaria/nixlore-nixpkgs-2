From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sun, 20 Aug 2023 14:16:31 +0000
Message-ID: <248762.c1685296729@nixpkgs.nixlore.dev>
In-Reply-To: <248762@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#issuecomment-1685296729
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've narrowed it down to using `nvim-treesitter.withAllGrammars` (unusable) `nvim-treesitter.withPlugins (p: some-subset-of-all-grammars)` (back to normal).

xref: https://github.com/nvim-treesitter/nvim-treesitter/issues/1436#issuecomment-1562778527
