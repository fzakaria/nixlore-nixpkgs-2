From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: drop symlink hack, avoid ldconfig on linux
Date: Sun, 31 Oct 2021 01:47:26 +0000
Message-ID: <143830.r793660003@nixpkgs.nixlore.dev>
In-Reply-To: <143830@nixpkgs.nixlore.dev>
References: <143830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143830#pullrequestreview-793660003
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures

Result of `nixpkgs-review pr 143830` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- glasgow
- python38Packages.glasgow
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.glasgow
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc

  3 packages failed to build:

- echidna
- python38Packages.manticore
- python39Packages.manticore

  8 packages built:

- haskellPackages.crackNum
- haskellPackages.hevm
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- haskellPackages.verifiable-expressions
- maude
- tamarin-prover
- yices

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
