From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 10:21:05 +0000
Message-ID: <122428.c836519241@nixpkgs.nixlore.dev>
In-Reply-To: <122428@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#issuecomment-836519241
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I just noticed that this flag is on by default: https://github.com/mongodb-haskell/bson/blob/d8e70185fb34a9e92aa98f17bf6a8c6bc1dc651d/bson.cabal#L28 Maybe if I just set the flag differently, `cabal2Nix` will pick it up correctly. How do I do that?
