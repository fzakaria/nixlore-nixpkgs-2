From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Kicad: 5.1.6 -> 5.1.8
Date: Sat, 07 Nov 2020 04:43:16 +0000
Message-ID: <103051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103051
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes and closes #99201

###### Motivation for this change
a new release

###### Things done

- fix update.sh to be able to generate versions.nix from scratch again
- update all versions to the latest revision
  - includes bumping kicad-unstable to the latest revision at the time

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - before `/nix/store/bszi8bh2nyaw1njljihxj46ywps46zc4-kicad-5.1.6	 6662184496`
  - after `/nix/store/5ncgzbr4szv9c7rfy75wcxyvp8nwj01b-kicad-5.1.8	 6786043024`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/marvin opt-in
/status needs_reviewer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103051
base-commit: 56d09147f13293dc365d08f857c787f12904a1f2
