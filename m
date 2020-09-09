From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gambatte: add alsa dependency, 2016-05-03 -> 2020-03-14
Date: Wed, 09 Sep 2020 06:26:50 +0000
Message-ID: <97507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97507
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `alsaLib` dependency to `gambatte` to fix [failing build](https://hydra.nixos.org/build/126785495).
Also bumps the version, although this is not necessary to fix the build.

###### Motivation for this change
Fixing the build in preparation for backporting to ZHF 20.09

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97507
base-commit: 607b0ae7aeb28227b8941c9a565ac20b0d38f6d5
