From: "novafacing" <novafacing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] smartgit: 19.1.1 -> 20.1.4
Date: Wed, 02 Sep 2020 22:50:48 +0000
Message-ID: <96980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96980
X-GitHub-Login: novafacing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Smartgit has received updates and will not open in free mode if not kept at latest. I have simply updated the version and updated a requirement that was crashing the app on my system. Prior to replacing `jre` with `jdk11`, smartgit crashed with error "GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported". This is fixed by updating the java dependency.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96980
base-commit: 278d8641c8da8cea2fa506e7a887d887ba38b14c
