From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] kreative-square-fonts: init at unstable-2021-01-29
Date: Sat, 30 Jan 2021 01:56:37 +0000
Message-ID: <111238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds the "Kreative Square" font, which is one of a handful of fonts in existence that have a perfect *square* appearance (width == height). There are actually 2 fonts. Below are their upstream descriptions:

- *Kreative Square* is the main variant. Use this one if possible.
- *Kreative Square SM* removes all characters not the same width as basic ASCII (combining characters, double-width characters, fixed-width spaces, etc.) for braindead programs that determine if a font is monospaced from its advance widths and not its PANOSE values (GNOME Terminal does this)."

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

I've built and installed this package and tested it by actually trying to use it in my Alacritty terminal, which worked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111238
base-commit: b2b193abc5587a058d9526caa9e9f8b5e62ba1e3
