From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jsoncpp: 1.9.2 -> 1.9.4
Date: Thu, 05 Nov 2020 12:42:42 +0000
Message-ID: <102923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102923
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Removing obsolete patches in the process

Adding new features:

* static flag (disabled by default) to generate a static library instead
* pkgsStatic override to use it
* addition of python3 test support
* removal of the intermediate object files in output
* split into multiple outputs
* pkgconfig .pc support files in $dev

Was not able to test the darwin build to check the local preBuild phase there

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102923
base-commit: 0de5ab3f20424c0dfb0a2a90ef2a136f7fa790d6
