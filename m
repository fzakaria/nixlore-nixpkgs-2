From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: tree-sitter-smali: init at v0.0.2
Date: Thu, 23 Feb 2023 02:11:34 +0000
Message-ID: <217788.c1441132960@nixpkgs.nixlore.dev>
In-Reply-To: <217788@nixpkgs.nixlore.dev>
References: <217788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217788#issuecomment-1441132960
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please update nvim-treesitter directly instead, this file is generated from nvim-treesitter's lock file. You can update all vim plugins with `pkgs/applications/editors/vim/plugins/update.py` (which can potentially cause other breakages), or manually update only nvim-treesitter [here](https://github.com/NixOS/nixpkgs/blob/af735e7623db2c72d5aa506bcef19fbb946f2b5e/pkgs/applications/editors/vim/plugins/generated.nix#L6480) and run `pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py`
