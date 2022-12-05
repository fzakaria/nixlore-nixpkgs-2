From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: patch out erroneous runtime deps due to cabal _Path module
Date: Mon, 05 Dec 2022 20:15:01 +0000
Message-ID: <204675.c1338109374@nixpkgs.nixlore.dev>
In-Reply-To: <204675@nixpkgs.nixlore.dev>
References: <204675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204675#issuecomment-1338109374
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that `nix-build -A emanote` causes both an executable and library build:

- `Building executable 'emanote' for emanote-0.8.0.0..`
- `Building library for emanote-0.8.0.0..`

That seems sensible but also the library isn't present in `./result/` so I feel like something funny is going on. Can anybody explain why the library is being built here? This happens without this patch too.
