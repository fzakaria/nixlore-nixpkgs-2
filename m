From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] carps-cups: init at unstable-2018-03-05
Date: Mon, 21 Dec 2020 10:19:20 +0000
Message-ID: <107313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107313
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adding support for old Canon printers(from project page):
Printer | Status
-|-
MF5730 | works
MF5750 | works
MF5770 | should work
MF5630 | works
MF5650 | should work
MF3110 | works
imageCLASS D300 | works
LASERCLASS 500 | should work
FP-L170/MF350/L380/L398 | should work
LC310/L390/L408S | works
PC-D300/FAX-L400/ICD300 | works
L180/L380S/L398S | works

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107313
base-commit: c030d1b85bbcc2772ea432b713d699710c8b537e
