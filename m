From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Add mason-{nvim,lspconfig-nvim,tool-installer-nvim}
Date: Wed, 04 Jan 2023 22:44:29 +0000
Message-ID: <183115.c1371513018@nixpkgs.nixlore.dev>
In-Reply-To: <183115@nixpkgs.nixlore.dev>
References: <183115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183115#issuecomment-1371513018
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plugin-specific overrides belong to the init commit, it doesn't make sense to have them in a separate commit (makes revert harder etc) but let's not spend too much time on this. Merging (you will know for your next vim plugin PR ;) )
