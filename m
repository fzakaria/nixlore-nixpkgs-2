From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cryptography: don't depend on pytest-benchmark
Date: Fri, 05 May 2023 09:00:33 +0000
Message-ID: <228439.c1535948915@nixpkgs.nixlore.dev>
In-Reply-To: <228439@nixpkgs.nixlore.dev>
References: <228439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228439#issuecomment-1535948915
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest-benchmark` tests are failing with python 3.11 now:
 - x86_64-linux https://hydra.nixos.org/build/218492126#tabs-buildsteps
 - aarch64-linux https://hydra.nixos.org/build/218533779#tabs-buildsteps
 - aarch64-darwin https://hydra.nixos.org/build/218438268#tabs-buildsteps
 - x86_64-darwin https://hydra.nixos.org/build/218555570#tabs-buildsteps

/cc PR #229429
