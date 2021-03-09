From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: Unbreak fakedata and fakedata-quickcheck and string-random
Date: Tue, 09 Mar 2021 11:27:09 +0000
Message-ID: <115509.c793748028@nixpkgs.nixlore.dev>
In-Reply-To: <115509@nixpkgs.nixlore.dev>
References: <115509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115509#issuecomment-793748028
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markus1189 Good point.

@maralorn Sorry, I feel like you keep explaining this to me and I keep immediately forgetting it.  What's the reason that a package will be marked `broken` even though there is no entry in the broken packages list in configuration-hackage2nix.yaml?

Above, @markus1189 is saying that [`string-random`](https://hackage.haskell.org/package/string-random) is marked broken in hackage-packages.nix even though there is no `string-random` in the broken packages list in configuration-hackage2nix.yaml.
