From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.middleclass: init at 4.1.1-0
Date: Mon, 02 Oct 2023 17:57:36 +0000
Message-ID: <258547.c1743488608@nixpkgs.nixlore.dev>
In-Reply-To: <258547@nixpkgs.nixlore.dev>
References: <258547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258547#issuecomment-1743488608
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updater is kinda tricky at the moment as you have noticed. You can generate the nix code by running luarocks-nix https://github.com/nix-community/luarocks-nix `luarocks nix middleclass`. It seems to fail though. I have a bunch of fixes in different related areas and I was planning to run an update of the lua package set this week  so if you dont mind I can do it in your stead this week ?
