From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add withPlugins
Date: Wed, 10 Mar 2021 22:39:23 +0000
Message-ID: <115445.c796249157@nixpkgs.nixlore.dev>
In-Reply-To: <115445@nixpkgs.nixlore.dev>
References: <115445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115445#issuecomment-796249157
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't tie the function that generates a collection of treesitter grammars to the plugin. Would be nice to have it generic as in the long run, this will be useful outside of the plugin (neovim can run fine without this plugin). Other editors may also need to install a collection of grammar.
