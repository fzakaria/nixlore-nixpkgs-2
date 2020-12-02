From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Wed, 02 Dec 2020 16:16:21 +0000
Message-ID: <105224.c737334956@nixpkgs.nixlore.dev>
In-Reply-To: <105224@nixpkgs.nixlore.dev>
References: <105224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105224#issuecomment-737334956
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clickhouse now needs LLVM10: you'll need to update `pkgs/top-level/all-packages.nix` to change the clickhouse customization to use llvmPackages10 instead of llvmPackages9, but that should be sufficient to get it to build - see the OfBorg failure: https://logs.nix.ci/?key=nixos/nixpkgs.105224&attempt_id=8b71ccee-d166-4ed4-a69c-cdb990c038f1
