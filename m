From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsForQt5.phonon-backend-gstreamer: add missing deps
Date: Sat, 19 Dec 2020 11:44:26 +0000
Message-ID: <107193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107193
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the majority of dependencies reported as not found, except of
CDDA support and GStreamer netbuffer support.

###### Motivation for this change
Get rid of warnings about dependencies not being found during the build.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] (N/A, no tests) Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (`nixpkgs-review` doesn't work due to https://github.com/Mic92/nixpkgs-review/issues/146)
- [x] (N/A, libs only) Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (no impact, before and after is 890566576)
- [x] (N/A) Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107193
base-commit: 453c116254abe3d7b6b9938ff8092447333db1aa
