From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Tue, 04 Aug 2020 20:10:19 +0000
Message-ID: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added cmocka back in and add a new dependency, python-setuptools.
Cmocka is added back because the unit tests would otherwise fail.

###### Motivation for this change

Update of the package upstream

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - [x] afl-clang-fast
  - [x] afl-clang-fast++
  - [x] afl-fuzz
  - [x] afl-system-config
  - [ ] afl-analyze
  - [ ] afl-cgroup
  - [ ] afl-cmin
  - [ ] afl-cmin.bash
  - [ ] afl-g++
  - [ ] afl-gcc
  - [ ] afl-gcc-fast
  - [ ] afl-g++-fast
  - [x] afl-gotcpu
  - [ ] afl-plot
  - [ ] afl-qemu-trace
  - [ ] afl-showmap
  - [ ] afl-tmin
  - [ ] afl-whatup
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I have only tested this lightly, so leaving it as a draft for now. Please let me know what your experience is if you're reading this and have tested anything :+1:.

cc @risicle

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94680
base-commit: ebb5b9ab2e38afb58abd4723a407b39198675754
