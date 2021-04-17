From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gnome3.{gnome-shell,metacity,gnome-flashback}: fix build
Date: Sat, 17 Apr 2021 07:09:05 +0000
Message-ID: <119690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119690
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Resolve these errors,
- the gnome-shell missing EGL header (`mesa` dependency fixed this)
- metacity missing `xorg.libXdestroy`
- gnome-flashback missing `xorg.libXxf86vm`

For #117081

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119690
base-commit: 425886d6c26fb650fbfe804d97f283aa53b622b7
