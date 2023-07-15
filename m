From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.package-list: dont report broken packages to Hackage
Date: Sat, 15 Jul 2023 12:40:13 +0000
Message-ID: <243601.c1636755723@nixpkgs.nixlore.dev>
In-Reply-To: <243601@nixpkgs.nixlore.dev>
References: <243601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243601#issuecomment-1636755723
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I keep the existing workflow, and extend hackage2tex to put a `transitivelyBroken` attribute into `meta`?

Or should I just parse `./pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml` directly from `./pkgs/development/haskell-modules/package-list.nix`?
