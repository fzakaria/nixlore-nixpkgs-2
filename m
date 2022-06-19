From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: update stackage and hackage
Date: Sun, 19 Jun 2022 21:52:10 +0000
Message-ID: <178022.c1159816557@nixpkgs.nixlore.dev>
In-Reply-To: <178022@nixpkgs.nixlore.dev>
References: <178022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178022#issuecomment-1159816557
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The incorrect `platforms` meta attribute on `hfsevents` is a bug in hackage2nix which atm uses platform settings from `PostProcess.hs`. I know how to fix it, but am not sure what the tidiest fix is yet. In any case it's not anything that needs to block the PR, just keep that in mind when cleaning up eval – these are just background noise atm (also the case for the lxc error and alsa-core).

Edit: Fix proposed as: https://github.com/NixOS/cabal2nix/pull/560
