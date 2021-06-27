From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pycairo is broken on darwin
Date: Sun, 27 Jun 2021 10:04:20 +0000
Message-ID: <128266.c869136149@nixpkgs.nixlore.dev>
In-Reply-To: <128266@nixpkgs.nixlore.dev>
References: <128266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128266#issuecomment-869136149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pygobject/pycairo/issues/238

We either need to enable the tee frontend in cairo or disable this test.

https://github.com/NixOS/nixpkgs/blob/4ba70da807359ed01d662763a96c7b442762e5ef/pkgs/development/libraries/cairo/default.nix#L67-L77

But we explicitly disabled tee for darwin in 8605dab96431d5a790e99a3f5f86ab2625747c10.
