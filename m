From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.{grammarToPlugin,grammarPlugins}: init
Date: Wed, 28 Dec 2022 15:38:58 +0000
Message-ID: <207908.c1366741444@nixpkgs.nixlore.dev>
In-Reply-To: <207908@nixpkgs.nixlore.dev>
References: <207908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207908#issuecomment-1366741444
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it is `(nvim-treesitter.withPlugins (p: [ p.org ]))` and not withGrammar. I've tested the tip with https://github.com/NixOS/nixpkgs/pull/208117/files and it works so not sure we need this MR anymore ? (`withGrammars` would be better than `withPlugins`)
