From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.haskell-language-server: 0.8.0 -> 0.9.0
Date: Tue, 09 Feb 2021 22:08:39 +0000
Message-ID: <112409.c776277293@nixpkgs.nixlore.dev>
In-Reply-To: <112409@nixpkgs.nixlore.dev>
References: <112409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112409#issuecomment-776277293
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti The Cabal 3.4 release breaks a lot of overrides. I have a commit in here to fix that. (Because it affects the hls builds for older versions.) Besides the question if this belongs in this PR, do you think pinning 3.2.1 this way is the right solution? There are tens of overrides in the configuration-ghc-*.nix files for older ghc versions where Cabal_3_2_1_0 is explicitely mentioned. I have no clue with which of these Cabal_3_4_0_0 would be compatible.
