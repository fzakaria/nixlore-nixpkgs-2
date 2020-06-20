From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mp4v2: 2.0.0 -> 4.1.3
Date: Sat, 20 Jun 2020 11:08:03 +0000
Message-ID: <91159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91159
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch into the maintainable fork. It is the community central fork.

To compile, removed old patch URL, and using new upstream patch URL that corresponds with maintenance of `4.1.3`.

I weighted-in upstream on the patch reasoning to be merged.

Strictify the hardening.

Documentation update.

###### Motivation for this change

Found that there is good, maintainable fork of the project.

Fork already used in Arch-based distros for quite some time: https://repology.org/project/libmp4v2/versions

Should close the "Vulnerability roundup 85: mp4v2-2.0.0: 6 advisories [9.8]" https://github.com/NixOS/nixpkgs/issues/90888, until this version goes through the new scan.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91159
base-commit: c56e688d4bdb8ab419bd67dda4eac4b6c1e5ad04
