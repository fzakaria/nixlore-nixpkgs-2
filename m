From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hevm: unbreak on aarch64-linux
Date: Mon, 03 Jan 2022 23:25:07 +0000
Message-ID: <153344.c1004424806@nixpkgs.nixlore.dev>
In-Reply-To: <153344@nixpkgs.nixlore.dev>
References: <153344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153344#issuecomment-1004424806
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` it will regenerate the 
`pkgs/development/haskell-modules/hackage-packages.nix` file and actually fix up the platform stuff.  I force-pushed this change.  Also, we generally target the `haskell-updates` branch for haskell-related changes, rather than `master`.

@ofborg build haskellPackages.hevm haskellPackages.sbv
