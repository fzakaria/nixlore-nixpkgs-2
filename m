From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:34:08 +0000
Message-ID: <244696.c1646259700@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1646259700
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one could potentially want to install only some grammars, and `vimPlugins.nvim-treesitter.withAllGrammars` does not achieve this

`vimPlugins.nvim-treesitter.withPlugins` has been updated to also use the pinned grammars, and everything should just work as long as they are supported by nvim-treesitter
