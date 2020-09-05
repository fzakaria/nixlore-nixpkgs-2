From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc job fails on release
Date: Sat, 05 Sep 2020 23:10:12 +0000
Message-ID: <97170.c687674412@nixpkgs.nixlore.dev>
In-Reply-To: <97170@nixpkgs.nixlore.dev>
References: <97170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97170#issuecomment-687674412
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn My first guess is we need to do some post processing https://github.com/NixOS/cabal2nix/blob/107370041adfa96e891576852b5c4cc7e5bbd225/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L153
