From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8107BinaryMinimal: remove at 8.10.7
Date: Mon, 04 Mar 2024 19:47:27 +0000
Message-ID: <167991.c1977338372@nixpkgs.nixlore.dev>
In-Reply-To: <167991@nixpkgs.nixlore.dev>
References: <167991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167991#issuecomment-1977338372
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the two `BinaryMinimal` variants are not used in `pkgs/top-level/haskell-packages.nix` anymore by now. Can the `minimal` argument be removed from both `8.10.7-binary.nix` and `9.2.4.binary.nix` now and this PR be closed?
