From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 16 Jul 2021 01:16:02 +0000
Message-ID: <129606.c881107449@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881107449
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the Agda stuff is fixed, I'd like to merge this in the next day or so.  Here's what I'm planning on marking broken (unless they get fixed in the next 24 hours, or someone absolutely needs me to hold off):

- [[:iphone::x:]](https://hydra.nixos.org/build/147726098) [[:apple::x:]](https://hydra.nixos.org/build/147727249) [[:penguin::x:]](https://hydra.nixos.org/build/147723498) [cedille](https://hydra.nixos.org/eval/1685837?filter=cedille) @marsam @mpickering (_edit:_ disabled in ff0c051 and 2990826)
- [[:penguin::x:]](https://hydra.nixos.org/build/147728188) [pkgsMusl.haskell.compiler.integer-simple](https://hydra.nixos.org/eval/1685837?filter=pkgsMusl.haskell.compiler.integer-simple.ghc8104) @nh2 @sternenseemann 
- the `haskell-writers` test on darwin: https://hydra.nixos.org/build/147768475 @sternenseemann.  The logs are basically empty for this, so I'm not sure what could be going on here.  This is causing mergeable https://hydra.nixos.org/build/147768479 to fail. (Maybe for this it is more appropriate just removing it from our `haskell-updates` jobset.) (_edit_: disabled in 9fdec6876eb)
