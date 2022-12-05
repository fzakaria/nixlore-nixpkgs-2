From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: patch out erroneous runtime deps due to cabal _Path module
Date: Mon, 05 Dec 2022 19:55:16 +0000
Message-ID: <204675.c1338083350@nixpkgs.nixlore.dev>
In-Reply-To: <204675@nixpkgs.nixlore.dev>
References: <204675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204675#issuecomment-1338083350
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this kind of patch should be obsoleted if/when https://github.com/haskell/cabal/pull/8534 lands and affected programs are patched to use the new mechanism for discovering/embedding dependency versions.
