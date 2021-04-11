From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 01:52:12 +0000
Message-ID: <119096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

kbd was outdated and kind of abandoned, held together with patches

the new version includes neo and dvorak-programmer (which where previously added as extra packages) and more

i don't have the hardware to test it on armv5tel-linux and mips

this package seem to be very important. 11503 packages have it as dependency, including systemd

i added myself as maintainer, but i would like to have a co-maintainer who migh know a bit more about the domain

i updated the test and added it to the package

cc @edolstra @aszlig @wkennington @Profpatsch @abbradar @rnhmjoj 

please review carefully!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) ( `nix-build . -A kbd.tests` )
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] manual build and checked
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119096
base-commit: 7cdc46f4e3cccd17b04ebe120a02e0906a91761f
