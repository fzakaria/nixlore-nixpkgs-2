From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: 1.0.2 -> 1.0.3
Date: Sun, 08 Aug 2021 23:31:56 +0000
Message-ID: <133194.c894873364@nixpkgs.nixlore.dev>
In-Reply-To: <133194@nixpkgs.nixlore.dev>
References: <133194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133194#issuecomment-894873364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133194` at 8ab578e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- pwndbg <https://gist.github.com/0e351a54ed7cd70fce82552eca66dd5b>
- pwntools <https://gist.github.com/63c53c0affb444e018eb360d03db254e> (python39Packages.pwntools)
- python38Packages.angr <https://gist.github.com/047b5e00739fbf69ee8265aa3555083c>
- python38Packages.angrop <https://gist.github.com/781a967e6806be67fb8479896b7176e2>
- python38Packages.manticore <https://gist.github.com/d535733dbf4c0ce9634f9a30ba8611b3>
- python38Packages.pwntools <https://gist.github.com/01f6f12c3d38870d6d66fe653ee47a54>
- python38Packages.qiling <https://gist.github.com/08f228c8ac8bfcf8ab932a85354cf354>
- python38Packages.unicorn <https://gist.github.com/d3544d610816c5acaca0e9547a1e8484>
- python39Packages.angr <https://gist.github.com/47ad6467f74b0dc0cf93e7116b2c1d8a>
- python39Packages.angrop <https://gist.github.com/6917c6e9b2fe4c52a30648c40632c7fa>
- python39Packages.manticore <https://gist.github.com/769da5e355bf161132465d87ce9a8e43>
- python39Packages.qiling <https://gist.github.com/2a34e1a338862f24db12168b0d540362>
- python39Packages.unicorn <https://gist.github.com/abfd903ad697ebbe44cc91b6eb06f420>
- unicorn <https://gist.github.com/55388b0a0ab0c16bbf0ce5cab811b7ca>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133194` at 8ab578e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- pwndbg
- pwntools (python39Packages.pwntools)
- python38Packages.angr
- python38Packages.angrop
- python38Packages.manticore
- python38Packages.pwntools
- python38Packages.qiling
- python38Packages.unicorn
- python39Packages.angr
- python39Packages.angrop
- python39Packages.manticore
- python39Packages.qiling
- python39Packages.unicorn
- unicorn
