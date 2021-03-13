From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: init at unstable-2021-03-09
Date: Sat, 13 Mar 2021 23:23:50 +0000
Message-ID: <116253.c798801162@nixpkgs.nixlore.dev>
In-Reply-To: <116253@nixpkgs.nixlore.dev>
References: <116253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116253#issuecomment-798801162
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fetchCargoTarball.sha256 changed on master? weird
```
installing
hash mismatch in fixed-output derivation '/nix/store/mn01d0jdyvkyq2rvcijxy7n5vy2cqnqv-squeekboard-unstable-2021-03-09-vendor.tar.gz':
  wanted: sha256:0gljbaj9qrsahf651hr6z6r51wpgrhq0ig2ldxi4qzajv08zbcpf
  got:    sha256:1qaqiaxqc4x2x5bd31na4c49vbjwrmz5clmgli7733dv55rxxias
cannot build derivation '/nix/store/nwv7yyvs8c09cfdvfm7vs9cz0iv60014-squeekboard-unstable-2021-03-09.drv': 1 dependencies couldn't be built
```
