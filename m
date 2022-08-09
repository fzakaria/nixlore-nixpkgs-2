From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Tue, 09 Aug 2022 08:21:34 +0000
Message-ID: <185719.c1209068274@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1209068274
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix can't unpack the src, looks like we should use fetchTarball here. As it looks like you are going to be involved in the lua ecosystem for a while would you mind fixing maintainers/scripts/update-luarocks-packages  so that it indeed uses fetchTarball here ? alternatively you could override the source pkgs/development/lua-modules/overrides.nix  but that's more a bandaid while the first solution would benefit everyone
