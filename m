From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add config to passthru
Date: Tue, 20 Oct 2020 15:32:44 +0000
Message-ID: <101100.c712939139@nixpkgs.nixlore.dev>
In-Reply-To: <101100@nixpkgs.nixlore.dev>
References: <101100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101100#issuecomment-712939139
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem (in my usage etc) is that the wrapper writes the file. I am preparing a PR with a function genNeovimConfig that returns `{ wrapperFlags, rcContent }` so that the caller can choose wether or not to wrap neovim with `-u init.vim` (which breaks neovim behavior and is not necessary in home-manager, which could write the file in ~/.config/nvim/init.vim
