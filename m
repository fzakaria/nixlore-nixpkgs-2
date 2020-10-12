From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-manager: 2.2.1 -> 3.1.0
Date: Mon, 12 Oct 2020 17:18:01 +0000
Message-ID: <100349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100349
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Changelog: (3.1.0, 3.0.0)](https://github.com/virt-manager/virt-manager/blob/master/NEWS.md)

###### Package changes
- Add `docutils`, because `virt-manager` now uses rst2man to generate man pages. I wasn't sure if the `nativeBuildInputs` is the correct place for `docutils`, but as far as I have tested, that's the only place where the build doesn't fail.

###### Notes
- `virt-manager` is now using `pytest`, so it might be easier to integrate tests. I haven't tried that though.
- I wasn't sure about the formatting of the file, so it might be incorrect.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100349
base-commit: 511f36333edc58e13df07c78f1232b5a535afcb2
