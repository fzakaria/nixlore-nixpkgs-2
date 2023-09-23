From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Sat, 23 Sep 2023 14:44:03 +0000
Message-ID: <244696.c1732333611@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1732333611
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by lazy-loading. For using with neovim, you should use `vimPlugins.nvim-treesitter.{withPlugins,withAllGrammars}` instead

> evaluating 220+ separate paths at start time

Evaluation should only happen when you rebuild your system, what do you mean by start time?
