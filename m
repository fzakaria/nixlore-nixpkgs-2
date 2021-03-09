From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: Unbreak fakedata and fakedata-quickcheck and string-random
Date: Tue, 09 Mar 2021 11:02:29 +0000
Message-ID: <115509.c793720298@nixpkgs.nixlore.dev>
In-Reply-To: <115509@nixpkgs.nixlore.dev>
References: <115509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115509#issuecomment-793720298
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `haskellPackages.string-random` appears to be a dependency of `fakedata`, and it is also marked broken.
> 
> Could you mark `string-random` as unbroken?

Hmm I can't find an entry in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` and grepping did not really bring something up.  But it **is** marked broken... :confused:
