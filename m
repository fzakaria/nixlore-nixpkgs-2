From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Wed, 09 Nov 2022 04:17:33 +0000
Message-ID: <198606.c1308190500@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1308190500
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nvim-treesitter is the only thing using `tree-sitter.withPlugins` at the moment in nixpkgs (there is also diffsitter that is using a "fork" of this), but there is a sizable amount of people using it outside nixpkgs (https://sourcegraph.com/search?q=tree-sitter.withPlugins), most of which for nvim and one for emacs
