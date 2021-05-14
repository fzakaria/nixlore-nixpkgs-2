From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krita: add breeze-icons
Date: Fri, 14 May 2021 01:08:13 +0000
Message-ID: <122934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122934
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise there are no icons available

###### Motivation for this change
fixes and closes  #122601

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/mvf8kqpn3izwbjslgy5vg117cs0pajfs-krita-4.4.3	 1448922416`
  - `/nix/store/gm8pna1m3azn0pf0qidia4bnybs2h34m-krita-4.4.3	 1448923184`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


ping maintainer @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122934
base-commit: 8d51ba4515a3ca023a9c302d3d5634037418f724
