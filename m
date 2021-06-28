From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] data/misc/svi: init
Date: Mon, 28 Jun 2021 23:43:48 +0000
Message-ID: <128572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128572
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding CDC Social Vulnerability Index data to nixpkgs.

It would be awesome to use nixpkgs as a curated and standardized interface to public data sets. This has some precedence, for instance with the inclusion of [machine-learning datasets](https://github.com/NixOS/nixpkgs/tree/3a8d7958a610cd3fec3a6f424480f91a1b259185/pkgs/data/machine-learning/mnist).

I started thinking about this while working within [OHDSI](https://github.com/OHDSI/), a large open-source, open-science health-data initiative. I am a part of a group that is looking to create applications and analyses on top of publicly available datasets relevant to health data. With all the trouble that government has keeping APIs alive and standard, it would be awesome to draw on the open-source community to provide this standardization and stability for applications that build on top of it. This, for instance, would be great for the Postgis Tiger geocoder, which is required to maintain shell scripts stored in sql tables to fetch un-pinned urls. Yuck! nixpkgs to the rescue?

I tried to start a discussion [here](https://discourse.nixos.org/t/public-gis-data-in-pkgs-data/13606), but it didn't gain much (any) interest. I'm hoping that opening this pull request might kick things off.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128572
base-commit: 3a8d7958a610cd3fec3a6f424480f91a1b259185
