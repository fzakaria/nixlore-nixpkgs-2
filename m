From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xplr: init at 0.5.4
Date: Tue, 20 Apr 2021 20:36:47 +0000
Message-ID: <119976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119976
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: add sayanarijit
maintainers: add suryasr007

###### Motivation for this change
To add [xplr](https://github.com/sayanarijit/xplr) to nixpkgs. The changes were taken from [suryasr007/xplr-nix](https://github.com/suryasr007/nixpkgs/tree/xplr-nix) and has been reworked.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119976
base-commit: 04bb7dc19bc7b382f76b186e9674397a4f371f4a
