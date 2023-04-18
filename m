From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Tue, 18 Apr 2023 21:27:55 +0000
Message-ID: <225496.c1513814881@nixpkgs.nixlore.dev>
In-Reply-To: <225496@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#issuecomment-1513814881
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should leave in pkgs/development/lua-modules/lib.nix instead, no need to have lib/ messed up with all nix2lang conversion functions. But if we dont use it in the repo it's hard to justify putting the code in nixpkgs.
