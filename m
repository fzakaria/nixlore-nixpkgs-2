From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] EDA tools update
Date: Fri, 17 Dec 2021 07:20:33 +0000
Message-ID: <151056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151056
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes some important bugfixes for Yosys I've been waiting on.

Apicula 1.0 was released this week too, but there's no update for that yet, since it's not yet on PyPI...

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151056
base-commit: 73de24ff8b72dad2ea6fb5259bce385402ec6575
