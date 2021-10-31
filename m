From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sublime{4,-merge}: Update packages.
Date: Sun, 31 Oct 2021 20:18:00 +0000
Message-ID: <144036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144036
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sublime text is nagging about an update, so I created this PR. I also ran it against sublime-merge since it's a related product. Appologies for not running the tests, I'm unsure how to do that since they're unfree packages and I can't just do `nix build .#sublime4` and `nix build .#sublime-merge`

Pinging listed maintainers:
@jtojnar
@wmertens
@demin-dmitriy
@zimbatm
@zookatron

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144036
base-commit: 48cf1ddb3698940dd909c51949e405b010af3668
