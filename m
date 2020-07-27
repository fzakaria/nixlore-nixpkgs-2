From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mycli: 1.21.1 -> 1.22.1
Date: Mon, 27 Jul 2020 10:40:55 +0000
Message-ID: <93965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93965
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest release (https://github.com/dbcli/mycli/compare/v1.21.1...v1.22.1).

Need to skip `mycli/packages/paramiko_stub/__init__.py` in `pytest` because this causes the tests to abort immediately.

Tested SSH connection to localhost and performed some queries over this connection.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/hy4h2y0yqwrgb3567f1yg1zmr7h1i5bi-mycli-1.21.1	  172317832
/nix/store/agbvr6qkq1pxly40sf1g8n2mcbdhaabc-mycli-1.22.1	  172335720
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93965
base-commit: 7bf0f7301a3fdd8478e8abe81df96fbbff5fb9e7
