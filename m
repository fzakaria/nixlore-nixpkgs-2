From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: Unbreak fakedata and fakedata-quickcheck and string-random
Date: Tue, 09 Mar 2021 13:26:47 +0000
Message-ID: <115509.c793896581@nixpkgs.nixlore.dev>
In-Reply-To: <115509@nixpkgs.nixlore.dev>
References: <115509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115509#issuecomment-793896581
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Oh, I'm sorry, you're completely right.  `string-random` _is_ in the broken packages list in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.  I don't know how I missed that when I looked for it.

@markus1189 If you remove `string-random` from the broken list I'll merge this in.
