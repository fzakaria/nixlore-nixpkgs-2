From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTest: document wait for stdout behavior, fix #144613
Date: Fri, 05 Nov 2021 04:54:12 +0000
Message-ID: <144679.c961626937@nixpkgs.nixlore.dev>
In-Reply-To: <144679@nixpkgs.nixlore.dev>
References: <144679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144679#issuecomment-961626937
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this against all previously failing tests and it fixes all of them.

```
nix build --print-build-logs -f nixos/tests/pt2-clone.nix
nix build --print-build-logs -f nixos/tests/ft2-clone.nix
nix build --print-build-logs -f nixos/tests/shattered-pixel-dungeon.nix
nix build --print-build-logs -f nixos/tests/xterm.nix
nix build --print-build-logs -f nixos/tests/containers-imperative.nix
nix build --print-build-logs -f nixos/tests/nfs/simple.nix
```
