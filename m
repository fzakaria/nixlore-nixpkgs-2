From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Thu, 12 Jan 2023 17:57:08 +0000
Message-ID: <189838.c1380789833@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1380789833
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work for all grammars apart from the tree-sitter one itself - `tree-sitter-query`. 
Both `checkhealth` and `TSInstallInfo` show that it is installed but once I open `*.scm` file I get an error message that it cannot be found.
