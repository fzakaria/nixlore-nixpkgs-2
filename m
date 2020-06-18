From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fedora-coreos-config-transpiler: init at 0.6.0
Date: Thu, 18 Jun 2020 18:16:30 +0000
Message-ID: <91057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91057
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We package the CoreOS [Container Linux Config Transpiler](https://github.com/coreos/container-linux-config-transpiler), but CoreOS Container Linux [has reached end of life](https://coreos.com/os/eol/), and has been superseded by Fedora CoreOS. The [Fedora CoreOS Config Transpiler](https://github.com/coreos/fcct) (FCCT) is the equivalent config transpiler for Fedora CoreOS.

I am not removing the original Container Linux Config Transpiler, because Container Linux lives on in [Flatcar Linux](https://www.flatcar-linux.org/).

The new package is a copy of the container-linux-config-transpiler package, with metadata updated and `postInstall` slightly simplified.

@pop I added you as a maintainer because you are the maintainer of the original config transpiler package, are you okay with that?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91057
base-commit: bd3bf7ee766fe371b87f1277961a055f20eb0e3e
