From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-sidenote: 0.19.0.0 -> 0.20.0.0, remove broken
Date: Sat, 18 Jul 2020 15:12:49 +0000
Message-ID: <93421.c660497157@nixpkgs.nixlore.dev>
In-Reply-To: <93421@nixpkgs.nixlore.dev>
References: <93421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93421#issuecomment-660497157
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just read the issue you linked to in the code.

I'd post a comment to that issue urging the author to make another release to Hackage.

However, if the author's decision is to not make any more releases to Hackage, than we have a separate way of supporting packages that aren't actually on hackage.  You might want to take a quick look at the `pkgs/development/haskell-modules/non-hackage-packages.nix` file.

I guess another solution is to take over the package on Hackage and do the uploads in place of the actual author.
