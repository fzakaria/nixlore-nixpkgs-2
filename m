From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Fri, 21 May 2021 05:56:15 +0000
Message-ID: <122586.c845675584@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-845675584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj Could you show an example of using this PR to build a Haskell package statically?

Simply try `nix-build -A pkgsStatic.haskellPackages.random`: it should fail with the error I mentioned above.
I'm not sure what's causing the bug to appear, because not every haskell package is affected, but most are, though.
