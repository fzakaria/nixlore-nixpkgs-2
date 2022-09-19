From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server for GHC 9.0.x compiled without hls-tactics-plugin
Date: Mon, 19 Sep 2022 14:59:57 +0000
Message-ID: <177759.c1251144359@nixpkgs.nixlore.dev>
In-Reply-To: <177759@nixpkgs.nixlore.dev>
References: <177759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177759#issuecomment-1251144359
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, while working on the migration to hls 1.8 I understood the flagsystem better. tactics support is simply disabled for ghc 9.0 in hls 1.7 here:

https://github.com/haskell/haskell-language-server/blob/b5a37f7fc360596899cb2945f363030f44156415/haskell-language-server.cabal#L267

This will be fixed in a few days when hls 1.8 lands in nixpkgs.
