From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] guile-1.8: fix CVE-2016-8605
Date: Tue, 23 Feb 2021 17:38:38 +0000
Message-ID: <114153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114153
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See https://github.com/NixOS/nixpkgs/pull/114093 for original discussion.

Result of `nixpkgs-review pr 114153` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages built:

- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- ballAndPaddle
- baresip
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- denemo
- disorderfs
- drgeo
- frescobaldi
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnufdisk
- guile-lint
- guile_1_8
- herbstluftwm
- knightos-kimg
- knightos-mkrom
- lilypond
- lilypond-unstable
- lilypond-with-fonts
- luksmeta
- mcron
- pantheon.elementary-session-settings
- slibGuile
- solfege
- tang
- texmacs
- udiskie
- webbrowser

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114153
base-commit: 721312288f7001215a0d482579cd013dec397d16
