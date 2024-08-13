From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin specific snippets
Date: Tue, 13 Aug 2024 21:46:19 +0000
Message-ID: <172538.c2287194520@nixpkgs.nixlore.dev>
In-Reply-To: <172538@nixpkgs.nixlore.dev>
References: <172538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172538#issuecomment-2287194520
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the sqlite.nvim was just an example, I did not mean it as an example to handle external dependencies, see for instance the fzf-hoogle-nvim example.

It's probably left better for another issue but I have little faith upon external_dependencies reliance. It would need a mapping between `external_dependencies` and all the distribs packages (if we consider only nixpkgs, luarocks-nix should be able to map the common ones, but what library name should rockspec authors use in their `external_dependencies` ?). Not only that but luarocks doesnt care about pkg-config for finding libraries, which is a pain for nixpkgs.
Even then, libraries might need special care. I think it's a multi-year project which I personally would refrain from. It's to handle problems like this we have nix :)
Now if anyone could make me believe this is possible, that would be the neorocks team but it's out of the scope of this issue (in my mind, we can create another ticket if you really want to tackle this).
