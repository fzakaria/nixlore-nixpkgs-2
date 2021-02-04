From: "pietdevries94" <pietdevries94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify-spicified: init
Date: Thu, 04 Feb 2021 17:42:30 +0000
Message-ID: <111946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946
X-GitHub-Login: pietdevries94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A little while back, spicetify-cli has been added to nixpkgs. However, Spicetify is build to edit the Spotify files, to theme/extend the application. To make this work with the immutable nature of nix, I made derivation in which the user can pass their config to the package. I personally used this for a while already in a personal repo (https://github.com/pietdevries94/spicetify-nix).

I also added the spicetify-themes package, to provide the most popular themes. I also noticed that the spicetify-cli package is missing some folders, as seen at the AUR (https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=spicetify-cli#n27)

I'm not entirely sure what the correct way forward is, but I thought it was most productive to make this PR, so I don't put in any more effort into the wrong direction.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/111946
base-commit: df9dac5e7754d38ee135d960d0fd5cfb86f3fc45
