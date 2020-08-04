From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.delta: 0.3.0 -> 0.4.0
Date: Tue, 04 Aug 2020 03:58:55 +0000
Message-ID: <94634.r460479563@nixpkgs.nixlore.dev>
In-Reply-To: <94634@nixpkgs.nixlore.dev>
References: <94634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94634#pullrequestreview-460479563
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successful test on nixos using `nix-build -A gitAndTools.delta https://github.com/zowoq/nixpkgs/archive/fe8590a18f86cf7631a723b8a9b3dd48b36bfb78.tar.gz` and piping some `git diff` output into `result/bin/delta`.

Reviewed-by: endgame <endgame@users.noreply.github.com>
