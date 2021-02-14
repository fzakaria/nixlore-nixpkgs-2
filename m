From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sbcl: add 2.1.1
Date: Sun, 14 Feb 2021 10:16:33 +0000
Message-ID: <113103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113103
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Provide the latest version of the compiler, which provides many bugfixes as well as a few optimisations.

###### Things done

- [ * ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
    - `/etc/nix/nix.conf` contains `sandbox = true`
    - tested via `nix-build -A sbcl_2_1_1` and comparing behaviour of `result/bin/sbcl` against that from sbcl_2_0_9 and default.
- Built on platform(s)
   - [ * ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - No test for sbcl
- [ * ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ * ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
   - Haven't spotted any
- [ * ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
   - IMO, anyway. This is my first PR, so YMMV. I'd like for this not to be my last PR, so feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113103
base-commit: 96b1107706ab6fa0c76c87010a97252671afd8bb
