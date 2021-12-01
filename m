From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] reStream: 1.1 -> 1.2.0
Date: Wed, 01 Dec 2021 04:12:37 +0000
Message-ID: <148091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148091
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates reStream to [1.2.0](https://github.com/rien/reStream/releases/tag/1.2.0) which has bug fixes.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - N/A [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I also modified how the shell script wrapping is done, so that the `restream --help` page looks better. Unsure how acceptable this method is - the general issue for that is #60260.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148091
base-commit: c6fc79a2ac611b58ff93574cf787260ed2101d06
