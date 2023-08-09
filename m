From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc94x: apply the Cabal cycle patch on aarch64-darwin
Date: Wed, 09 Aug 2023 17:44:03 +0000
Message-ID: <247723.c1671874174@nixpkgs.nixlore.dev>
In-Reply-To: <247723@nixpkgs.nixlore.dev>
References: <247723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247723#issuecomment-1671874174
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here's the difference: the following patch is only added to GHC 9.4.4 and 9.4.5: https://github.com/NixOS/nixpkgs/blob/195975b1387b69ac5566338819298d7abc595ac3/pkgs/development/compilers/ghc/9.4.5.nix#L193-L200

Any objection to adding it to all 9.4.x versions?

I will also generate a new patch file that patches perfectly, but I'd prefer not to make two, especially as that patch above seems prudent regardless of GHC version.
