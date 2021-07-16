From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 16 Jul 2021 09:51:40 +0000
Message-ID: <129606.c881323743@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * [[penguinx]](https://hydra.nixos.org/build/147728188) [pkgsMusl.haskell.compiler.integer-simple](https://hydra.nixos.org/eval/1685837?filter=pkgsMusl.haskell.compiler.integer-simple.ghc8104) @nh2 @sternenseemann
> 
> IMO, there is no need to, there is no strong promise that stuff in `pkgsMusl` works and it fails quite quickly.

I'm fine with having it marked as broken; we know it currently doesn't work, might as well tell the user at evaluation time that there's work to do in nixpkgs, perhaps they'll contribute vs being disappointed by a compile failure :)

I've looked into it shortly, but not figured out how to convince the build to find in which directory to look for `-lgmp`. `--with-gmp-libraries` seemed ineffective for this.

So this will need some deeper investigation.
