From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treesitter grammars: look for scanner.c
Date: Mon, 08 Feb 2021 23:51:26 +0000
Message-ID: <108639.c775543005@nixpkgs.nixlore.dev>
In-Reply-To: <108639@nixpkgs.nixlore.dev>
References: <108639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108639#issuecomment-775543005
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in here as a user that ran into this issue and opened #111526. One alternative to the above is to explicitly specify which files to compile for each grammar similar to how [nvim-treesitter does it](https://github.com/nvim-treesitter/nvim-treesitter/blob/d879a76bb914c0d9b2b64555f552b1f77ba6956d/lua/nvim-treesitter/parsers.lua#L32). While this is a bit more work upfront, it eliminates the guessing game (and I don't imagine the list of files will change all that often). This is what I'm doing for my personal tree-sitter package. [Here's a gist](https://gist.github.com/colinxs/3dd115767f9d58fa72fbf767fec7717a) that would help get started.
