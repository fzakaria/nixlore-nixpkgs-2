From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stockfish: darwin build support
Date: Fri, 12 Feb 2021 21:59:06 +0000
Message-ID: <112943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112943
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR allows stockfish to build successfully for Darwin/x86. Does not add support for apple-silicon, as Nix still seems to be solidifying its approach to the new chipset.

Note: I had to modify the makeFlags, as the Stockfish Makefile hardcodes g++, and this doesn't work with clang.

###### Things done

- Built on platform(s)
   - [X ] macOS
   - [ X] other Linux distributions
- [ X] Tested execution of all binary files (usually in `./result/bin/`)
- [X ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112943
base-commit: 6964689aff0e97424e594a52bf90673576ee8878
