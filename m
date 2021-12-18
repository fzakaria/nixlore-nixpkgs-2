From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: add support for plugins
Date: Sat, 18 Dec 2021 06:05:50 +0000
Message-ID: <151155.c997151828@nixpkgs.nixlore.dev>
In-Reply-To: <151155@nixpkgs.nixlore.dev>
References: <151155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151155#issuecomment-997151828
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also pack a plugin named librime-lua [here](https://github.com/Vonfry/nixpkgs/blob/init/librime-lua/pkgs/development/libraries/librime/librime-lua.nix). However, the wrapper is ugly because some plugins must be put under librime source tree for librime's CMakeLists.txt when building.
