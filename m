From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-shell: 3.36.4 -> 3.36.5
Date: Mon, 17 Aug 2020 15:26:49 +0000
Message-ID: <95694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95694
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump.
Release news:

> 3.36.5
> ======
> * Fix extension updates when many extensions are installed [Jeremias; [!1363](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1363)]
> * Fix missing icons in on-screen keyboard [Emre; [#2631](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2631), [#3007](https://gitlab.gnome.org/GNOME/gnome-shell/issues/3007)]
> * Fix delay when showing calendar events [Sebastian; [#2992](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2992)]
> * Fix app picker regressions on small displays [Sebastian; [#2234](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2234), [!1375](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1375), [!1378](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1378)]
> * Fix top bar navigation when NumLock is active [Olivier; [#550](https://gitlab.gnome.org/GNOME/gnome-shell/issues/550)]
> * Delay login animation until wallpaper has loaded [Michael; [#734996](https://gitlab.gnome.org/GNOME/gnome-shell/issues/734996)]
> * Revert changes that caused mispositioning in overview in multi-monitor setups
>   [Robert; [#2971](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2971)]
> * Reset auth prompt on login screen on VT switch before fade in [Ray; [#2997](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2997)]
> * Fix stuck grab when destroying open popup menu [Florian; [#3022](https://gitlab.gnome.org/GNOME/gnome-shell/issues/3022)]
> * Misc. bug fixes and cleanups [Florian, Carlos, Andre, Jonas; [!1357](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1357), [!1371](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1371),
>   [!1381](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1381), [#3037](https://gitlab.gnome.org/GNOME/gnome-shell/issues/3037), [#3005](https://gitlab.gnome.org/GNOME/gnome-shell/issues/3005), [!1386](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1386), [!1390](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1390)]
>
> Contributors:
>   Michael Catanzaro, Jonas Dreßler, Olivier Fourdan, Carlos Garnacho,
>   Sebastian Keller, Robert Mader, Andre Moreira Magalhaes, Florian Müllner,
>   Jeremias Ortega, Ray Strode, Emre Uyguroglu
>
> Translators:
>   Boyuan Yang [zh_CN], Rafael Fontenelle [pt_BR]

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95694
base-commit: 496818f702f01dd8a896d702f2d75029d9af924b
