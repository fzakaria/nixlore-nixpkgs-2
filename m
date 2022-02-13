From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 0.1.27 -> 0.1.28
Date: Sun, 13 Feb 2022 21:21:30 +0000
Message-ID: <159880.r881045426@nixpkgs.nixlore.dev>
In-Reply-To: <159880@nixpkgs.nixlore.dev>
References: <159880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159880#pullrequestreview-881045426
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Changes in this version:
> * Add base names ternary and senary
> * Reduce CLI binary sizes


```
❯ sudo nix-store -r /nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28 \
  --option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
  --option trusted-public-keys '
  nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
this path will be fetched (0.64 MiB download, 2.22 MiB unpacked):
  /nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28
copying path '/nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28' from 'https://nix-community.cachix.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28
❯ /nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28/bin/fend --version
0.1.28
❯ /nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28/bin/fend 'ternary'
base 3
❯ /nix/store/zr1m7dmhzbgrpj2nsr2c5qa31fs7p73q-fend-0.1.28/bin/fend 'senary'
base 6
```

Looks good!

Reviewed-by: djanatyn <djanatyn@users.noreply.github.com>
