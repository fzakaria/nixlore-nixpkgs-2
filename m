From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ujprog: init at 3.0.92
Date: Mon, 17 Aug 2020 23:16:54 +0000
Message-ID: <95720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95720
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[ujprog](https://github.com/f32c/tools/tree/master/ujprog) is a JTAG programmer for the ULX3S and ULX2S open source FPGA development boards. The boards use Lattice parts that are capable of being programmed using the reverse engineered prjtrellis and icestorm toolchains, respectively. This addition will allow Nix users to program their devices after generating FPGA bitstreams using the tools described above (both are already packaged in NIx).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95720
base-commit: 1551f30187eb1cc072592ccdff7f48745a244a9c
