From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postman: 8.10.0 -> 9.0.4
Date: Wed, 13 Oct 2021 11:53:56 +0000
Message-ID: <141490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141490
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`postman` 9.0.4 includes a feature for automating consecutive API calls. I want to use this :).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). <-- I think so.....

I'm a little new to submitting changes. And I'm a little lazy, so I didn't follow all of the above steps. Please let me know if you need me to do any other tests or make any other changes.

I did test spinning up this build output (it's used in [my OS system flake](https://github.com/johnrichardrinehart/nix/blob/ef5db03a4148ac29e29aef77303aef7f28a42d3a/users/ardan.nix#L5)). `postman` seems to run just fine :) .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141490
base-commit: 0d0182ff7e0b55029619c4791c8aa7033316a083
