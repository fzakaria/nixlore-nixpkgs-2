From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] publicsuffix-list: 2019-05-24 -> 2021-09-03
Date: Sat, 04 Sep 2021 11:47:20 +0000
Message-ID: <136680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136680
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The publicsuffix-list data file in Nix is pretty out of date. Trying to fix this long-term with occasional updates is probably not all that great (vs. keeping it up-to-date on the target machine by refetching), but this is definitely the easiest way to get another update in.

###### Things done

I have tested building the package on Ubuntu. I have not done a full recompilation of all packages depending on this package because a) it's an update to a single data file and b) it affects a ton of reverse dependencies.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136680
base-commit: b1db7ae7fb8af14735904421fa7359e2a2e785d1
