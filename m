From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pikopixel: init at 1.0-b9e
Date: Sun, 06 Dec 2020 21:53:03 +0000
Message-ID: <106102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106102
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm having some problems with the application: the auxiliary windows constantly appear and disappear when clicking. I'm not sure if that's due to my window manager setup, so it'd be nice if someone with gnome/kde/something else tested it.
EDIT: I tested it on GNOME, and there are no issues, so it's just my setup.

Finally, I have no idea how to build this for darwin, and ofborg is down, so any help for that platform is appreciated. Is it just a matter of adding `xcbuild` to `nativeBuildInputs`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106102
base-commit: 30526f59a11838a45af8031c90ebf818aa74225e
