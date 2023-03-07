From: "dtzSiFive" <dtzSiFive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circt: init at 1.29.0
Date: Tue, 07 Mar 2023 15:08:42 +0000
Message-ID: <214870.c1458336741@nixpkgs.nixlore.dev>
In-Reply-To: <214870@nixpkgs.nixlore.dev>
References: <214870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214870#issuecomment-1458336741
X-GitHub-Login: dtzSiFive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: https://github.com/dtzSiFive/circt-nix (updated regularly to latest git, backed by cachix).  LLVM is split out so it's not rebuilt on every update and can be built in somewhat smaller pieces (although we bump LLVM weekly so that mostly helps folks using this very actively / cachix-friendliness).  Includes development shell for anyone hacking on CIRCT.

When I get some cycles, I'll try to revive the MLIR PR to nixpkgs and help here as needed :+1:, not sure when that'll be :sweat_smile:.  FWIW CIRCT makes releases roughly weekly now.
