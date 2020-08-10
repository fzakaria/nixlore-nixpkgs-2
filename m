From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-boxes: 3.36.5 -> 3.36.6
Date: Mon, 10 Aug 2020 09:32:11 +0000
Message-ID: <95063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95063
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump.
Release news:
```
3.36.6 - Aug 06, 2020
=====================

Changes since 3.36.5

  - Restore support to download from URI in the VM creation assistant
  - Update recommended downloads for new OS releases
  - Various improvements on the machine display management
  - Account for offset of event_box child when relaying display events
  - Only downscale SPICE displays to prevent undersired upscaling
  - Update gtk-frdp to include recent RDP authentication fixes
  - Added/updated/fixed translations:
    - Slovenian
    - Kazakh
    - Ukrainian

```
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

CC: @jtojnar @worldofpeace @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95063
base-commit: c6975c45c3d65bd70c6566d1dcd0604eeba1cdc4
