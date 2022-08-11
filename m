From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Thu, 11 Aug 2022 16:37:55 +0000
Message-ID: <185719.c1212223926@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1212223926
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that still not build because of the glibc and pkg-config dependencies?

these can be added to pkgs/development/lua-modules/overrides.nix  like for other packages. Hopefully in the future we can automatically add these dependencies from the rockspec
