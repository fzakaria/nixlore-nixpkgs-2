From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kent: restore building version 404
Date: Tue, 20 Dec 2022 10:48:54 +0000
Message-ID: <206991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206991
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This restores building kent version 404, and closes #195704.

This is affecting unstable and 22.11.

See https://github.com/ucscGenomeBrowser/kent/pull/54

###### Things done

Patching 'jmp_buf htmlRecover' to 'extern jmp_buf htmlRecover'.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [ ] Tested, as applicable:
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
      (they do print their help)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206991
base-commit: b8588dbde31c79548693d39d9f827b924ceb615d
