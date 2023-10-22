From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Sun, 22 Oct 2023 23:39:52 +0000
Message-ID: <222907.c1774232870@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1774232870
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bunch of neovim changes so you may want to wait for those to reach master before doing the following change but I would prefer that we proceed as in home-manager:
- we always write init.lua (depending on wrapRc)
- if there is viml content, we load it from the init.lua, either we source an init.vim in store (as in HM) or you inline it as you prefer.
