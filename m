From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add withPlugins
Date: Tue, 16 Mar 2021 08:53:07 +0000
Message-ID: <115445.c800075592@nixpkgs.nixlore.dev>
In-Reply-To: <115445@nixpkgs.nixlore.dev>
References: <115445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115445#issuecomment-800075592
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto makes sense, I'll try to make the function more generic and move it to the tree-sitter derivation. We can use that function in the nvim-treesitter plugin derivation to put the grammars in the expected location by the plugin
