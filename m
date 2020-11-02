From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_telepathy-idle:_0.2.0_=E2=86=92_0.2.2?=
Date: Mon, 02 Nov 2020 08:39:18 +0000
Message-ID: <102449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Update (switches to Meson and Python 3)
  https://github.com/TelepathyIM/telepathy-idle/blob/telepathy-idle-0.2.2/NEWS#L1-L38
* Enable tests
  * Had to disable twisted since two of those are failing on internal timeout.
* Move build time dependencies to nativeBuildInputs.
* Use pkg-config instead of pkgconfig alias
* Format the expression
* Correct the license (based on source code comments, some files are 2.1-only, others 2.1-or later).

Does not build without https://github.com/TelepathyIM/telepathy-idle/pull/10

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102449
base-commit: 2c931312ce6c7baf91ec98e164bef0241fc20aa6
