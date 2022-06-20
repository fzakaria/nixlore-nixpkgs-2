From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc922.servant-server fails to build
Date: Mon, 20 Jun 2022 17:08:14 +0000
Message-ID: <176423.c1160675854@nixpkgs.nixlore.dev>
In-Reply-To: <176423@nixpkgs.nixlore.dev>
References: <176423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176423#issuecomment-1160675854
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GoldsteinE In general, Haskell packages outside of `haskellPackages` (so currently things like `haskell.packages.ghc923`) aren't guaranteed to build even if they are not marked broken.

That said, we do appreciate PRs getting packages in the other Haskell package sets building, if you want to investigate this issue and send a patch.
