From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 18:57:04 +0000
Message-ID: <198606.rc1008911239@nixpkgs.nixlore.dev>
In-Reply-To: <198606.rc1008907432@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.rc1008907432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1008911239
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/grammars.lua b/pkgs/applications/editors/vim/plugins/nvim-treesitter/grammars.lua
> @@ -0,0 +1,39 @@
> +local parsers = require("nvim-treesitter.parsers")

> `vim.json.encode` is nondeterministic

You can just run the nvim command in the python script, and then sort keys. Then the intermediate data is not stored.

>  which can make the json a lot bigger then it needs to be

This script is run only once during updating yes? That's not so often.
