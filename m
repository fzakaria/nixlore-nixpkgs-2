From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.greenclip: unbreak
Date: Fri, 28 May 2021 01:57:35 +0000
Message-ID: <124593.c850055940@nixpkgs.nixlore.dev>
In-Reply-To: <124593@nixpkgs.nixlore.dev>
References: <124593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124593#issuecomment-850055940
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged in NixOS/cabal2nix#496, updated our `cabal2nix-unstable` version, umarked `greenclip` as broken in cd36dc4d98c6438, and regenerated the hackage packages in 99e97c88f0e.

@teto If you're a `greenclip` user and you want to keep it working, I urge you to become a maintainer for `greenclip` by adding yourself to

https://github.com/NixOS/nixpkgs/blob/259177f1097be0f8de5969242e98f8e026df8037/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L123-L130

You'll get pinged if greenclip ever stops building on Hydra.  For instance, in a message like https://github.com/NixOS/nixpkgs/pull/123682#issuecomment-847454060.
