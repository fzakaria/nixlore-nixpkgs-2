From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Sun, 27 Nov 2022 18:03:27 +0000
Message-ID: <185719.c1328306831@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1328306831
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to pass any URL it gets into `gen_src_from_git_url`: https://github.com/nix-community/luarocks-nix/blob/7b3cc90ebf07813ed511f530cc50d602e9502001/src/luarocks/cmd/nix.lua#L459

Should there be a check around this code to use a different prefetcher if needed?
