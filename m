From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [20.09] backport of graalvm{8,11}-ce, babashka clj kondo
Date: Thu, 12 Nov 2020 11:50:57 +0000
Message-ID: <103598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103598
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
clj-kondo and babashka is currently broken on 20.09 and this fixed it

cherry-picked from, PR and message
674c9afb727e4558e3b6162bb164e847606b105c #99631 graalvm{8,11}-ce: init at 20.2.0
3341f6c1fc87099e906e6cc1f1a1437124cdf673 #102693 babashka,clj-kondo: Depend on graalvm-ce
172cbb8eb7663de4fb2cced894d7b90d2275250e  #102867 babashka: 0.0.97 -> 0.2.3
045c2abdfafaab8b7e080439cbd6c50c9c74bd49 #103096 clj-kondo: 2020.04.05 -> 2020.11.07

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
/status needs_reviewer

cc: @jonringer @glittershark

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103598
base-commit: 87645f7222515f604f91b56121f2b9c9ddc90ae8
