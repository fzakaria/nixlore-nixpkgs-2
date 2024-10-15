From: "hasufell" <hasufell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Tue, 15 Oct 2024 09:39:15 +0000
Message-ID: <212716.c2413395365@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2413395365
X-GitHub-Login: hasufell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, as far am I aware ghcup does not offer to install a ghc which works on nixos.

Recent GHCs provide fully static bindists, but there was an issue with those bindists, but I forgot what it was... it fell over with cabal (I don't remember if it was during static or dynamic linking).

https://downloads.haskell.org/~ghc/9.10.1/ghc-9.10.1-x86_64-alpine3_12-linux-static.tar.xz
