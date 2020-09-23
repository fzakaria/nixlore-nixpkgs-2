From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc doesn't build on Raspberry Pi 4
Date: Wed, 23 Sep 2020 19:08:29 +0000
Message-ID: <96154.c697907817@nixpkgs.nixlore.dev>
In-Reply-To: <96154@nixpkgs.nixlore.dev>
References: <96154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96154#issuecomment-697907817
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the future reference: the supposed root cause (https://gitlab.haskell.org/ghc/ghc/-/issues/15275), a linking? bug in GHC isn't fixed, but it seems that no fix is to be expected in near future.
