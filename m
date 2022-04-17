From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.coq_nvim needs aditional handling
Date: Sun, 17 Apr 2022 13:51:31 +0000
Message-ID: <168928.c1100880504@nixpkgs.nixlore.dev>
In-Reply-To: <168928@nixpkgs.nixlore.dev>
References: <168928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168928#issuecomment-1100880504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have to patch the plugin, you should communicate with upstream to see how to work around that.
any additionnal dependency can be set in pkgs/applications/editors/vim/plugins/overrides.nix .

Remain the python dependencies to add to the neovim provider: I dont know how to automate that part, at least there is no system in place. Maybe we should just add the plugins as neovim's wrapper's dependencies and add any python dependency to neovim's python provider.
