From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Sat, 29 Jul 2023 01:14:50 +0000
Message-ID: <245527.c1656504481@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#issuecomment-1656504481
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245527` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- diffoscope
- diffoscope.dist
- diffoscope.man
- edl
- edl.dist
- gef
- pwndbg
- python310Packages.ropper
- python310Packages.ropper.dist
- python311Packages.ropper
- python311Packages.ropper.dist

  4 packages failed to build:

- python310Packages.angrcli
- python310Packages.angrcli.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist

  57 packages built:

- adenum
- capstone
- capstone_4
- pwntools (python310Packages.pwntools)
- pwntools.dist (python310Packages.pwntools.dist)
- python310Packages.angr
- python310Packages.angr.dist
- python310Packages.angrop
- python310Packages.angrop.dist
- python310Packages.capstone
- python310Packages.capstone.dist
- python310Packages.capstone_4
- python310Packages.capstone_4.dist
- python310Packages.karton-autoit-ripper
- python310Packages.karton-autoit-ripper.dist
- python310Packages.karton-config-extractor
- python310Packages.karton-config-extractor.dist
- python310Packages.malduck
- python310Packages.malduck.dist
- python310Packages.qiling
- python310Packages.qiling.dist
- python310Packages.r2pipe
- python310Packages.r2pipe.dist
- ropgadget (python310Packages.ropgadget)
- ropgadget.dist (python310Packages.ropgadget.dist)
- python310Packages.telfhash
- python310Packages.telfhash.dist
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python311Packages.capstone
- python311Packages.capstone.dist
- python311Packages.capstone_4
- python311Packages.capstone_4.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.malduck
- python311Packages.malduck.dist
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.r2pipe
- python311Packages.r2pipe.dist
- python311Packages.ropgadget
- python311Packages.ropgadget.dist
- python311Packages.telfhash
- python311Packages.telfhash.dist
- radare2
- rehex
- rizin
- tracy
- volatility3
- volatility3.dist

Result of `nixpkgs-review pr 245527` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.angrcli
- python310Packages.angrcli.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist

  70 packages built:

- adenum
- capstone
- capstone_4
- diffoscope
- diffoscope.dist
- diffoscope.man
- edl
- edl.dist
- gef
- iaito
- imhex
- pwndbg
- pwntools (python310Packages.pwntools)
- pwntools.dist (python310Packages.pwntools.dist)
- python310Packages.angr
- python310Packages.angr.dist
- python310Packages.angrop
- python310Packages.angrop.dist
- python310Packages.capstone
- python310Packages.capstone.dist
- python310Packages.capstone_4
- python310Packages.capstone_4.dist
- python310Packages.karton-autoit-ripper
- python310Packages.karton-autoit-ripper.dist
- python310Packages.karton-config-extractor
- python310Packages.karton-config-extractor.dist
- python310Packages.malduck
- python310Packages.malduck.dist
- python310Packages.qiling
- python310Packages.qiling.dist
- python310Packages.r2pipe
- python310Packages.r2pipe.dist
- ropgadget (python310Packages.ropgadget)
- ropgadget.dist (python310Packages.ropgadget.dist)
- python310Packages.ropper
- python310Packages.ropper.dist
- python310Packages.telfhash
- python310Packages.telfhash.dist
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python311Packages.capstone
- python311Packages.capstone.dist
- python311Packages.capstone_4
- python311Packages.capstone_4.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.malduck
- python311Packages.malduck.dist
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.r2pipe
- python311Packages.r2pipe.dist
- python311Packages.ropgadget
- python311Packages.ropgadget.dist
- python311Packages.ropper
- python311Packages.ropper.dist
- python311Packages.telfhash
- python311Packages.telfhash.dist
- radare2
- rehex
- rizin
- tracy
- volatility3
- volatility3.dist

^ These "angrcli" derivations are broken on "master". It's not the PR's fault.
