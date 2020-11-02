From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocaml-libvirt: 0.6.1.4.2017-11-08-unstable -> 0.6.1.5
Date: Mon, 02 Nov 2020 21:22:12 +0000
Message-ID: <102533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102533
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix a few problems and bumps it to the latest version:

* `git://git.annexia.org/git/ocaml-libvirt.git` was not working, it should have been `git://git.annexia.org/ocaml-libvirt.git`
* Anyway http://git.annexia.org/?p=ocaml-libvirt.git;a=summary says the repo is obsolete, suggesting https://libvirt.org/git/?p=libvirt-ocaml.git;a=summary which in turn is a mirror of https://gitlab.com/libvirt/libvirt-ocaml.git which seems to be a right source to use
* Comments from git log suggest other packages needed 0.6.1.5 version while it wasn't even released. It is released now, so let's use it.
* Plus build fixes for new version.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102533
base-commit: ff16a8b8e9ff3a30b012203fbc658bd2e5bf696f
