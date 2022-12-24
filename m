From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.5.20220921 -> 9.7.20221224
Date: Sat, 24 Dec 2022 23:59:12 +0000
Message-ID: <206844.c1364597167@nixpkgs.nixlore.dev>
In-Reply-To: <206844@nixpkgs.nixlore.dev>
References: <206844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206844#issuecomment-1364597167
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like hadrian no longer correctly adds the path togmp to the bignum-gmp package db entry, so linking is afflicted with problems.
