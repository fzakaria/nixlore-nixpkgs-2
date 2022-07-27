From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.telescope-media-files-nvim: init at 2021-10-21
Date: Wed, 27 Jul 2022 15:13:56 +0000
Message-ID: <183091.c1196891487@nixpkgs.nixlore.dev>
In-Reply-To: <183091@nixpkgs.nixlore.dev>
References: <183091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183091#issuecomment-1196891487
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the global update breaks vim-clap (try nixpkgs-review) 
```
1 package failed to build:
vimPlugins.vim-clap
```
so either you discard that commit or you fix vim-clap (updating rust hashes I believe).
