From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell gio system dependency escalation
Date: Sat, 15 Jul 2023 01:14:43 +0000
Message-ID: <243553.c1636607030@nixpkgs.nixlore.dev>
In-Reply-To: <243553@nixpkgs.nixlore.dev>
References: <243553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243553#issuecomment-1636607030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Maybe this is the cabal issue we've had problems with for a while now?

https://github.com/NixOS/nixpkgs/blob/405d3d38b3f21b05be5344b0dbf31aafc1e72659/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix#L164-L192

https://github.com/haskell/cabal/issues/8455
