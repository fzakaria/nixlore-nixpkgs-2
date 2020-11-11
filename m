From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [20.09] cherrypick working graalvm-ce, clj-kondo + babashka from master
Date: Wed, 11 Nov 2020 22:05:51 +0000
Message-ID: <103505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103505
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
clj-kondo and babashka is currently broken on 20.09 and this fixed it

cherry-picked from, PR and message
76807acbcbeb57f457ad71f957638c5db05f3db2 #103096 clj-kondo: 2020.04.05 -> 2020.11.07
43ae9045f85c2f4210b5b7df32ea17d821d7988a  #102867 babashka: 0.0.97 -> 0.2.3
bb885bc8832f57786cb059ea6947bc5e6ac30811 #102693 babashka,clj-kondo: Depend on graalvm-ce
569c825242a96a7dc713ce8b8ed000b5f3e6b432 #99631 graalvm{8,11}-ce: init at 20.2.0

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/marvin opt-in
/status needs_merger

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103505
base-commit: 3a6ee98b9ea1761e4c85bc3bb14cf1a6fb61ff3c
