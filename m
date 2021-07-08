From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chia: 1.1.7 -> 1.2.0
Date: Thu, 08 Jul 2021 12:32:28 +0000
Message-ID: <129639.c876400077@nixpkgs.nixlore.dev>
In-Reply-To: <129639@nixpkgs.nixlore.dev>
References: <129639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129639#issuecomment-876400077
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129639` at c8c1be98 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- chia
- python38Packages.chiapos
- python38Packages.chiavdf
- python39Packages.chiapos
- python39Packages.chiavdf

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'clvm_rs==0.1.7' doesn't match anything in file 'setup.py'
Near pkgs/applications/blockchains/chia/default.nix:83:0:
```
   |
83 |     description = "Chia is a modern cryptocurrency built from scratch, designed to be efficient, decentralized, and secure.";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'clvm==0.9.6' doesn't match anything in file 'setup.py'
Near pkgs/applications/blockchains/chia/default.nix:83:0:
```
   |
83 |     description = "Chia is a modern cryptocurrency built from scratch, designed to be efficient, decentralized, and secure.";
   | ^
```
--------

Result of `nixpkgs-review pr 129639` at a6f192f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- chia
- python38Packages.chiapos
- python38Packages.chiavdf
- python39Packages.chiapos
- python39Packages.chiavdf
