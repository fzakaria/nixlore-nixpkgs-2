From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 23:57:37 +0000
Message-ID: <142602.c961522078@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-961522078
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first 3 run fine but the plasma5 one fails because firefox is currently broken on staging
```
nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix
nix build -f ./lib/tests/release.nix
nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux

nix-build ./nixos/release-combined.nix -A nixos.iso_plasma5.x86_64-linux
```
