From: "nichtsfrei" <nichtsfrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cgreen: init at 1.4.0
Date: Tue, 25 May 2021 20:34:35 +0000
Message-ID: <124426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124426
X-GitHub-Login: nichtsfrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cgreen is a modern unit test and mocking framework for C and C++.

To make it easy to write C in a test driven fashion with proper output
and relatively easy integration Cgreen is usually a good choice. To make
it easy to write C programs on nixos it would be great to have this
library available.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124426
base-commit: 5d3f6739e5abbd1c32dc44fa782297fda70aac00
