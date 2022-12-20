From: "PrimaMateria" <PrimaMateria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add ChatGPT.nvim
Date: Tue, 20 Dec 2022 20:42:43 +0000
Message-ID: <206938.c1360174130@nixpkgs.nixlore.dev>
In-Reply-To: <206938@nixpkgs.nixlore.dev>
References: <206938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206938#issuecomment-1360174130
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added the dependencies to the `overrides.nix`. But this will only install them to the store, and it will not automatically include them to the list of plugins used in neovim. So, the user will still need to explicitly list them in their configuration. At least, it didn't work with my flake I have used for testing.
