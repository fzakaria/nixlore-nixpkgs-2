From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.keymap-layer-nvim: init at 2022-07-16
Date: Mon, 24 Oct 2022 09:19:15 +0000
Message-ID: <197403.c1288712486@nixpkgs.nixlore.dev>
In-Reply-To: <197403@nixpkgs.nixlore.dev>
References: <197403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197403#issuecomment-1288712486
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you include the "vimPlugins: update" commit, it makes reviewing harder and also makes the PR more likely to conflict with other vim PRs. If you do include the commit, can you also include a nixpkgs-review report so that we have an idea whether it breaks the vim plugins that interact with rust/node (the main issue with vim plugin updates) ?
