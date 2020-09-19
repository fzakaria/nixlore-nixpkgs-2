From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_foot:_1.4.4_=E2=86=92_1.5.0,_fcft:_2.2.6_=E2=86=92_?= =?utf-8?q?2.3.1,_tllist:_1.0.2_=E2=86=92_1.0.4?=
Date: Sat, 19 Sep 2020 10:43:18 +0000
Message-ID: <98270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98270
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

<https://codeberg.org/dnkl/foot/releases/tag/1.5.0>

Also update dependencies since their lower bounds have increased with this update.

* <https://codeberg.org/dnkl/tllist/releases/tag/1.0.4>
* <https://codeberg.org/dnkl/tllist/releases/tag/1.0.3>
* <https://codeberg.org/dnkl/fcft/releases/tag/2.3.1>
* <https://codeberg.org/dnkl/fcft/releases/tag/2.3.0>
* <https://codeberg.org/dnkl/fcft/releases/tag/2.2.7>

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98270
base-commit: 54a0a400f2d1ab30764cf752dd107a86fef11ffa
