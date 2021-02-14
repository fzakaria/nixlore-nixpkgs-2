From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sbcl 2.1.1: Remove debug output
Date: Sun, 14 Feb 2021 18:03:29 +0000
Message-ID: <113132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113132
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some debug output from the `patchPhase` that seems to serve no
lasting purpose.

###### Motivation for this change

As suggested by @SuperSandro2000 when reviewing my commit adding sbcl-2.1.1, I've removed a few lines whose purpose only seemed to be to confirm that the right version was being compiled.

###### Things done

- [ * ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ * ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
   - n/a - no tests for this
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ * ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
   - n/a - no relevant documentation
- [ * ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113132
base-commit: a09b4440e976fd1190d7946ffd573cbba545ff8c
