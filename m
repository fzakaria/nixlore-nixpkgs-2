From: "GOKOP" <GOKOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translate-shell: added missing (runtime) dependency on hexdump
Date: Wed, 24 Nov 2021 00:59:35 +0000
Message-ID: <146322.c977337027@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322#issuecomment-977337027
X-GitHub-Login: GOKOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system it does work *until* I call `nix-shell --pure -A translate-shell` (just tested it in the most up to date git repo), *then* it doesn't work. Otherwise it's able to find `hexdump` in the PATH (which it shouldn't rely on if it's not in the dependencies I guess?)

Edit: ofc I `nix-build` it first cause it's a bit cleaner than building it from nix-shell
