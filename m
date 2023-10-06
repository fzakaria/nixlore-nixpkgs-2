From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] haskellPackages: update stackage and hackage
Date: Fri, 06 Oct 2023 15:46:09 +0000
Message-ID: <259060.c1750954253@nixpkgs.nixlore.dev>
In-Reply-To: <259060@nixpkgs.nixlore.dev>
References: <259060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259060#issuecomment-1750954253
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have a [build error in aeson 1.5.6.0](https://hydra.nixos.org/build/237232524/nixlog/1/tail), which is already in master.

It affects at least according to overrides spago, descriptive, structured-haskell-mode, and nix-linter (and ghcjs-base in ghcjs).

Apparently, no-one complained so I vote in favor of ripping aeson 1.5.6.0 out. But maybe there are different opinions?
