From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary overrides
Date: Mon, 21 Mar 2022 05:34:25 +0000
Message-ID: <164529.c1073501751@nixpkgs.nixlore.dev>
In-Reply-To: <164529@nixpkgs.nixlore.dev>
References: <164529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164529#issuecomment-1073501751
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Ok, I have adopted your suggested approach. I got NixOS installed and I discovered some other packages that really didn't need any overrides any more. I tested this using `nix-shell -p haskellPackages.ghc922.{semigroupoids,witherable,tasty-hedgehog,lucid,hedgehog,cryptohash-sha1,cryptohash-md5,scientific,hashtables,these,split,tar,vector,zlib,retry,mono-traversable,cryptonite,memory,aeson-diff}` . I can't get the `nixpkgs-review` line from the template to work, it seems to want to build everything, even stuff that is completely unrelated to Haskell.
