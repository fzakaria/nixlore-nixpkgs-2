From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] neovim: pass packpath via --cmd
Date: Fri, 12 Aug 2022 07:38:04 +0000
Message-ID: <184364.c1212821986@nixpkgs.nixlore.dev>
In-Reply-To: <184364@nixpkgs.nixlore.dev>
References: <184364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184364#issuecomment-1212821986
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it and it looked ok. This removes:
- the python2 warnings (it has been put into place in last release),
-  removes vim-plug and vam support when using neovim.override (too costly to support as is)
- the best part is passing packpath via the command line instead of init.vim. Means we can avoid writing init.vim if no customRC is set
