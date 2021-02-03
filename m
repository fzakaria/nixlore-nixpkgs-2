From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash_5 fails to build on master
Date: Wed, 03 Feb 2021 21:07:44 +0000
Message-ID: <111805.c772823682@nixpkgs.nixlore.dev>
In-Reply-To: <111805@nixpkgs.nixlore.dev>
References: <111805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111805#issuecomment-772823682
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on NixOS x86_64 (`nix build nixpkgs#bash_5`)

```
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 -l8 SHELL=/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash
cd . && autoconf
/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash: autoconf: command not found
make: *** [Makefile:785: configure] Error 127
```

Hydra too https://hydra.nixos.org/build/135957178/1/tail
