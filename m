From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] GNOME 40: more updates
Date: Fri, 14 May 2021 14:43:38 +0000
Message-ID: <122997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122997
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- gnome.gnome-shell: 40.0-unstable-2021-05-01 → 40.1
- gnome.mutter: 40.0 → 40.1
- gnome.gnome-shell-extensions: 40.0 → 40.1
- graphene: 1.10.2 → 1.10.6
- gnome.gnome-todo: 3.28.1 → 40.0
- libportal: 0.3 → 0.4
- gnome-connections: 3.38.1 → 40.0.1
- gtk-frdp: init at 3.37.1-unstable-2020-10-26
- gnome.gnome-remote-desktop: 0.1.9 → 40.1
- gnome.gnome-calendar: 40.0 → 40.1
- dfeet: 0.3.15 → 0.3.16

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
GitHub: https://github.com/NixOS/nixpkgs/pull/122997
base-commit: 72948af15bf52f9111a42b3e9866b9c2d426ece9
