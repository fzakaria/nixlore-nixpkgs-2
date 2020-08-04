From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot access :FZF from within neovim anymore
Date: Tue, 04 Aug 2020 21:07:07 +0000
Message-ID: <90715.c668825674@nixpkgs.nixlore.dev>
In-Reply-To: <90715@nixpkgs.nixlore.dev>
References: <90715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90715#issuecomment-668825674
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `fzf` (the plain go package) includes in `${fzf.out}/share/vim-plugins` the `fzf.vim` plugin file but we don't have a consensus regarding https://github.com/NixOS/nixpkgs/issues/56338 .
