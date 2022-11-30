From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: change phase of luarocks-move-data hook
Date: Wed, 30 Nov 2022 12:41:15 +0000
Message-ID: <203666.c1332085520@nixpkgs.nixlore.dev>
In-Reply-To: <203666@nixpkgs.nixlore.dev>
References: <203666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203666#issuecomment-1332085520
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For which plugin do you see this ? what nixpkgs version ? 
on master:
`ls $(nix-build -A vimPlugins.orgmode)/doc` contains the tags file on master even though the repo doesn't https://github.com/nvim-orgmode/orgmode/tree/master/doc 
so seems like it works.

Not opposed to the PR, just trying to understand. Also would be nice to have a way to test this, maybe in pkgs/applications/editors/neovim/tests/default.nix ? even though it's not directly related to neovim, would be useful to check that
