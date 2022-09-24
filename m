From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sat, 24 Sep 2022 02:40:52 +0000
Message-ID: <192273.c1256839329@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1256839329
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm rebuilding the rest of my workstation environment with `haskellPackages = haskell.packages.ghcHEAD`

Only failure was `base-compat` (and its dependees), which also fails on `x86_64-linux` for me ([and for OfBorg](https://github.com/NixOS/nixpkgs/pull/192273/checks?check_run_id=8525772867)).

Of course a *lot* of stuff depends on `base-compat`, but what's left built okay.
