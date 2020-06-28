From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libosmium: 2.15.5 -> 2.15.6
Date: Sun, 28 Jun 2020 14:26:35 +0000
Message-ID: <91725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91725
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream bugfix release.

Releases on GitHub:
- [libosmium 2.15.6](https://github.com/osmcode/libosmium/releases/tag/v2.15.6)
- [osmium-tool 1.12.1](https://github.com/osmcode/osmium-tool/releases/tag/v1.12.1) (included in this PR, because [the only change](https://github.com/osmcode/osmium-tool/compare/v1.12.0...v1.12.1) since 1.12.0 is to require the new libosmium version)

Upstream code changes:
- [libosmium `v2.15.5..v2.15.6`](https://github.com/osmcode/libosmium/compare/v2.15.5...v2.15.6)
- [osmium-tool `v1.12.0..v1.12.1`](https://github.com/osmcode/osmium-tool/compare/v1.12.0...v1.12.1)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/91725
base-commit: 595a3d14b7bf11049087d3cd5b9153548b8133c2
