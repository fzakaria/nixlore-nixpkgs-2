From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Fri, 23 Jun 2023 13:13:08 +0000
Message-ID: <239357.c1604267782@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1604267782
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpilgrem Thanks a lot for reporting this.

I haven't yet had time to look into this in depth, but let me ping the rest of the Haskell team in case someone else has a good idea @NixOS/haskell.

Also ping @nh2 since he's done some work recently in https://github.com/nh2/static-haskell-nix and may have an idea of what could be going on here.
