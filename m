From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-scrollbar: init at 2020-12-13
Date: Mon, 17 May 2021 19:46:05 +0000
Message-ID: <106824.c842584872@nixpkgs.nixlore.dev>
In-Reply-To: <106824@nixpkgs.nixlore.dev>
References: <106824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106824#issuecomment-842584872
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sometimes there are issues with our file and some vim plugins trigger this error. Can you retry with `./pkgs/misc/vim-plugins/update.py --proc=1  --debug INFO` This is a safe option and when it fails at least you will know which plugin triggers this (but it should be ok now).
