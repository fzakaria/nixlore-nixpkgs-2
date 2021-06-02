From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sundials: fix download URL and hash
Date: Wed, 02 Jun 2021 02:03:36 +0000
Message-ID: <125316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125316
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The old URL doesn't seem to be available anymore (fails with 403 Forbidden error).

The tarball in the new URL contains a few changes from the old one, so the hash has changed.

Specifically, only the following files have changed:

* sundials-5.7.0/doc/arkode/ark_examples.pdf
* sundials-5.7.0/doc/arkode/ark_guide.pdf
* sundials-5.7.0/doc/cvode/cv_examples.pdf
* sundials-5.7.0/doc/cvode/cv_guide.pdf
* sundials-5.7.0/doc/cvodes/cvs_examples.pdf
* sundials-5.7.0/doc/cvodes/cvs_guide.pdf
* sundials-5.7.0/doc/ida/ida_examples.pdf
* sundials-5.7.0/doc/ida/ida_guide.pdf
* sundials-5.7.0/doc/idas/idas_examples.pdf
* sundials-5.7.0/doc/idas/idas_guide.pdf
* sundials-5.7.0/doc/kinsol/kin_examples.pdf
* sundials-5.7.0/doc/kinsol/kin_guide.pdf

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Added a release notes entry if the change is major or breaking
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125316
base-commit: b21b75786db414da726a03e32a1892e97470aa97
