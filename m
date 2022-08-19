From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wofi-emoji: 2021-05-24 -> 2022-08-19
Date: Fri, 19 Aug 2022 19:57:44 +0000
Message-ID: <187494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187494
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

No upstream changelog, GitHub diff of the previous and this commit: https://github.com/dln/wofi-emoji/compare/bfe35c1..HEAD
Added missing dependencies; without those the program would fail at runtime (it did previously)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
I couldn't get these to run, my low-end hardware ran out of memory :( (or something related to the CPU, not sure)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187494
base-commit: cfe12e8c8a43a5fe5d8c13cdb97cb2ab0a20c847
