From: "stig" <stig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ox-rss: init at version 20230129
Date: Sun, 29 Jan 2023 18:46:11 +0000
Message-ID: <213419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213419
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This package lets you generate an RSS feed from an Org document in Emacs. It used to be part of org-contrib, but has been maintained outside it by Nick Savage for about 1 year. It recently changed maintainer to Benedict Wong, who has added it to Melpa.

Homepage: https://github.com/benedicthw/ox-rss
Previous location: https://gitlab.com/nsavage/ox-rss

I have tested this locally. Installing ox-rss from this recipe I'm able to generate an RSS feed for my blog.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

~PS: this is my first time adding a melpa-package, and I'm not sure if I'm expected to include the change to recipes-archive-melpa.json. Happy to remove it if not!~ I rebased my contribution on a recent change to master which brought in the required changes to recipes-archive-melpa.json.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213419
base-commit: 4578498df5e4ab236df8983a0ac23f9fe46f1e85
