From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 01 Jun 2023 02:45:59 +0000
Message-ID: <235226.c1571243648@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1571243648
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exciting work, @natsukium! That conan part really got me when I gave this a try - cool to see you could just drop it.

The R package should be handled similarly to [xgboost](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/xgboost/default.nix#L66), since catboost isn't in CRAN and we'd like the CUDA support. The R support can be handled in a separate commit, though, so feel free to merge when you're ready.
