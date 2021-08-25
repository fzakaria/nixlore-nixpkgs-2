From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Wed, 25 Aug 2021 22:36:43 +0000
Message-ID: <135711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is finally a bsc release! Let's use it. 

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Things todo

This isn't quite done yet -- the [testsuite](https://github.com/B-Lang-org/bsc-testsuite) got merged into this repo, and I haven't quite got it working yet -- `longTests` is still WIP, but the smoke tests still work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135711
base-commit: 5dae71ea08de782cd178fc45b002ac8fe1767813
