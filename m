From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vimplugin update to fix coc
Date: Mon, 30 May 2022 06:39:29 +0000
Message-ID: <175324.c1140759399@nixpkgs.nixlore.dev>
In-Reply-To: <175324@nixpkgs.nixlore.dev>
References: <175324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175324#issuecomment-1140759399
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so #162815 just seems to rebuild plugins for which we have an override that mentions cargo somewhere. There are currently four of them: `LanguageClient-neovim`, `sniprun`, `vim-clap`, and `vim-markdown-composer`, I just built them successfully so I guess everything's alright regarding rust-based plugins.

This PR is ready.
