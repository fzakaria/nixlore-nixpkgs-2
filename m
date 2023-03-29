From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helix: unable to fetch / build custom tree-sitter grammars
Date: Wed, 29 Mar 2023 11:44:03 +0000
Message-ID: <223732.c1488449135@nixpkgs.nixlore.dev>
In-Reply-To: <223732@nixpkgs.nixlore.dev>
References: <223732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223732#issuecomment-1488449135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `nvim-treesitter` has a setting to configure it to compile grammars [into a separate directory](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/doc/nvim-treesitter.txt#L46-L74), maybe helix could fall back to also consider `~/.local/state/helix` (`XDG_STATE_HOME`) instead, especially if the global path is read-only?
