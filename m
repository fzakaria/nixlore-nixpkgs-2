From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates haskellPackages.lzma hydra build fail
Date: Sat, 10 Apr 2021 18:21:42 +0000
Message-ID: <118996.c817182740@nixpkgs.nixlore.dev>
In-Reply-To: <118996@nixpkgs.nixlore.dev>
References: <118996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118996#issuecomment-817182740
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix would be to find the list with aliases for haskell system dependencies and introduce an alias "lzma -> xz".
Sadly I can‘t find this list right now. I am not even sure if it‘s in nixpkgs or cabal2nix … \cc @cdepillabout @peti.
