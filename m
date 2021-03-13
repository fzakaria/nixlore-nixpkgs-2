From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kgx: init at unstable-2021-03-13
Date: Sat, 13 Mar 2021 20:50:22 +0000
Message-ID: <116244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116244
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[King's Cross](https://gitlab.gnome.org/ZanderBrown/kgx) is a simple terminal emulator for GNOME. It's a popular terminal for use on mobile devices with Phosh.

The last release (0.2.1) was tagged a year ago and a lot of changes have taken place since then, thus the unstable version is being submitted here.

~~Upstream report for the missing `gio-unix-2.0` dependency (#36468): https://gitlab.gnome.org/ZanderBrown/kgx/-/issues/53~~ [Fixed](https://gitlab.gnome.org/ZanderBrown/kgx/-/commit/105adb6a8d09418a3ce622442aef6ae623dee787) by upstream

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116244
base-commit: 86c7e9297d57437822ba166df98cc47f17ef255b
