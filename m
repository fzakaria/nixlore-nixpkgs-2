From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.polynomial: Fix build failures for ghc 9
Date: Tue, 17 May 2022 04:16:26 +0000
Message-ID: <173328.c1128391589@nixpkgs.nixlore.dev>
In-Reply-To: <173328@nixpkgs.nixlore.dev>
References: <173328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173328#issuecomment-1128391589
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew Could you remove the package from the broken list, and run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit` and push it to this PR as well?
