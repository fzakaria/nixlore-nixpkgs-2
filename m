From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix: add aws-crt-cpp
Date: Wed, 20 Oct 2021 05:22:49 +0000
Message-ID: <142300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142300
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nix/issues/5404
https://github.com/NixOS/nixpkgs/issues/142107

Nix upstream will be fine until nixos-21.05-small includes https://github.com/NixOS/nixpkgs/commit/abbb7c6e60b60f2a516b8a69c45c5b8bb415cc0f.

###### Things done
added `aws-crt-cpp` to awsDeps

Only minimal testing done with minimal architectures and deployments. Needs additional review.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Fixes #142107

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142300
base-commit: a9b7ae8883026a5f613a3813c3625a14eb376726
