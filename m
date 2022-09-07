From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Wed, 07 Sep 2022 04:13:45 +0000
Message-ID: <185719.c1238887013@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1238887013
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Doesn't seem to be working, the zip URL from sqlite.org is detected as a git URL and the fetching fails

Responsible code path: https://github.com/nix-community/luarocks-nix/blob/bf320edf3ff71492bdb6b1fbe6794a557c1f33cb/src/luarocks/cmd/nix.lua#L454-L459
