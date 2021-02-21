From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: try to shallow fetch commits when supported
Date: Sun, 21 Feb 2021 18:16:30 +0000
Message-ID: <113934.c782900887@nixpkgs.nixlore.dev>
In-Reply-To: <113934@nixpkgs.nixlore.dev>
References: <113934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113934#issuecomment-782900887
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113934` at 91ca97c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit <https://gist.github.com/430f0494c326ad60b29ef7cfdde3d426>
- update-nix-fetchgit <https://gist.github.com/901b346704bc5e845a667a7ed9176de3>

  9 packages built:

- bundix <https://gist.github.com/cb6383cbcef119a430e98d66edadf8ec>
- cabal2nix
- crate2nix <https://gist.github.com/46ad088b988c829070ba82b6a7bd8cd8>
- dep2nix <https://gist.github.com/c5e4db44558f415e23136eca9bffb832>
- go2nix <https://gist.github.com/09f16ed82e2181f286b412469e4be37a>
- nix-prefetch-git <https://gist.github.com/88cf104630aebbe2ac75da94972ec308>
- nix-prefetch-scripts <https://gist.github.com/3736c19f8a9043e0d2c5299f0c05074b>
- nix-update-source <https://gist.github.com/98ad8b3945615d5fb2f6c472d9ecc722>
- vgo2nix <https://gist.github.com/645263f869c38bb89ed88299395e0c2d>

--------

Result of `nixpkgs-review pr 113934` at 91ca97c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit <https://gist.github.com/231430f2f7df5398c1cad3fb12ebfe7b>
- update-nix-fetchgit <https://gist.github.com/3bb1b80945a212c648fac7ca8d1cffe9>

  10 packages built:

- bundix <https://gist.github.com/7268cf39a0200df59e44fda697350903>
- cabal2nix
- crate2nix <https://gist.github.com/600794d547196f86718c11fd05ce9b89>
- crystal2nix <https://gist.github.com/10b1f781a8b1fe47f8d92daa937eaafd>
- dep2nix <https://gist.github.com/70cf7002ac95d4d8a59cf85b9c9a0055>
- go2nix <https://gist.github.com/7fab4a55a82635d4370e7e65e688760c>
- nix-prefetch-git <https://gist.github.com/8dce58c6848bbd76354a84e2a702f291>
- nix-prefetch-scripts <https://gist.github.com/99e2626f345b11cf79652391bb1b3162>
- nix-update-source <https://gist.github.com/6f78945859e7ee262f147631ae9ba43e>
- vgo2nix <https://gist.github.com/735d324f502afe69da7938a7ac70100d>
