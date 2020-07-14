From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/54] [20.03] Gnome 3.34 updates (the sequel)
Date: Tue, 14 Jul 2020 12:28:25 +0000
Message-ID: <93114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93114
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I have:
* ran `update.nix`
* excluded updates that didn't make sense
* did one's outside the version bound that did make sense
* did backports from master where possible

I haven't built anything, not sure if I should split this into a `staging-20.03` PR and a `release-20.03` PR.

---

This is a re-PR of https://github.com/NixOS/nixpkgs/pull/85974, but on a gnome-20.03 branch in nixpkgs because I need a hydra jobset.

https://hydra.nixos.org/jobset/nixpkgs/gnome-stable#tabs-evaluations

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93114
base-commit: 3e24c3ecc0c458c400fe4fedfbbf8dccb9e6d52d
