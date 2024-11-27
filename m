From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-Grammalecte: init at 2021-07-27
Date: Wed, 27 Nov 2024 21:05:30 +0000
Message-ID: <151095.c2504768073@nixpkgs.nixlore.dev>
In-Reply-To: <151095@nixpkgs.nixlore.dev>
References: <151095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151095#issuecomment-2504768073
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could add the snippet `let g:grammalecte_cli_py='${pkgs.python3Packages.grammalecte}/bin/grammalecte-cli.py'` in `passthru.initLua` see unicode-vim in overrides.nix
