From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patroni: disable
Date: Wed, 03 Feb 2021 18:49:09 +0000
Message-ID: <111792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This package has been failing for many months now
```
$ hydra-check patroni
Build Status for nixpkgs.patroni.x86_64-linux on unstable
✖ (Timed out) patroni-1.6.5 from 2021-02-02 - https://hydra.nixos.org/build/136240715

Last Builds:
✖ (Timed out) patroni-1.6.5 from 2021-01-30 - https://hydra.nixos.org/build/135912396
✖ (Timed out) patroni-1.6.5 from 2021-01-24 - https://hydra.nixos.org/build/135615903
✖ (Cancelled) patroni-1.6.5 from 2021-01-22 - https://hydra.nixos.org/build/135435184
✖ (Timed out) patroni-1.6.5 from 2021-01-18 - https://hydra.nixos.org/build/135223171
✖ (Timed out) patroni-1.6.5 from 2021-01-15 - https://hydra.nixos.org/build/135086945
✖ (Timed out) patroni-1.6.5 from 2021-01-14 - https://hydra.nixos.org/build/135080123
✖ (Timed out) patroni-1.6.5 from 2021-01-13 - https://hydra.nixos.org/build/135020305
✖ (Timed out) patroni-1.6.5 from 2021-01-11 - https://hydra.nixos.org/build/134727321
✖ (Timed out) patroni-1.6.5 from 2021-01-09 - https://hydra.nixos.org/build/134702211
```
cc @limeytexan

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111792
base-commit: d1f97a5eb5115289071d8449f26e7b92ce6b6709
