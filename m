From: "kylewlacy" <kylewlacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex-media-player: remove myself as a maintainer
Date: Wed, 25 Nov 2020 05:21:10 +0000
Message-ID: <104863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104863
X-GitHub-Login: kylewlacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I jumped on the Nix train some years ago, but since then I've stepped away from the ecosystem at large. Since then, my situation is pretty different, and it's hard for me to find the time to review even minor changes these days (however sporadic). As such, I don't want to give the false impression that I can act as an active maintainer for the package, so I think it's best if I remove myself from the `maintainers` list.

@B4dM4n I know you've done some version bumps and done general maintenance on `plex-media-player`... I don't want to impose, but would you be interested in picking it up?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104863
base-commit: f9d71bfbb00edea6bfbccd672222b199123c168f
