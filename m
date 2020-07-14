From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spdlog: 1.6.0 -> 1.7.0
Date: Tue, 14 Jul 2020 08:35:48 +0000
Message-ID: <93098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93098
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS,
   - [ ] macOS
   - [x] other: debian (stable) with nix
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size: 2581792 -> 2582608 (- 816) [1]
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

[1] master (before):

```
/nix/store/c2l6jvasisdpwz3cs7jppimpskghck4n-spdlog-0.17.0            376496
/nix/store/6f6imx474gl4kwgkz74i4pf74jyy351l-spdlog-1.6.0            2581792
```

after:

```
/nix/store/c2l6jvasisdpwz3cs7jppimpskghck4n-spdlog-0.17.0            376496
/nix/store/gx1lp0zq6sh1m9ixhx5v1c0c4hv7r51h-spdlog-1.7.0            2582608
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93098
base-commit: 7bf0f7301a3fdd8478e8abe81df96fbbff5fb9e7
