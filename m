From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell infrastructure doesn't include sublibs with cabal
Date: Thu, 19 Dec 2024 09:47:46 +0000
Message-ID: <191481.c2553246864@nixpkgs.nixlore.dev>
In-Reply-To: <191481@nixpkgs.nixlore.dev>
References: <191481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191481#issuecomment-2553246864
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to patch `*.conf` files by adding `exposed: True` to subliraries. this way ghci is able to load modules but cabal still doesn't see them. It seems we have several mechanisms for looking up libraries.

BTW is there issue for tracking progress on this?
