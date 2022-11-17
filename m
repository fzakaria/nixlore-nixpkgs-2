From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] haskellPackages: update stackage and hackage
Date: Thu, 17 Nov 2022 15:04:04 +0000
Message-ID: <200740.c1318769040@nixpkgs.nixlore.dev>
In-Reply-To: <200740@nixpkgs.nixlore.dev>
References: <200740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200740#issuecomment-1318769040
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blocker seems to be HLS (cc @maralorn) build and eval failures, cabal2nix build failure on GHC 9.2.4 is expected for the moment (arithmetic primops problem on  aarch64).
