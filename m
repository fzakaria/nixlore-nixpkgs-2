From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fujprog: init at 4.6
Date: Thu, 20 Aug 2020 17:47:17 +0000
Message-ID: <95867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95867
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[fujprog](https://github.com/kost/fujprog) is a JTAG programmer for the ULX3S and ULX2S open source FPGA development boards. The boards use Lattice parts that are capable of being programmed using the reverse engineered prjtrellis and icestorm toolchains, respectively. This addition will allow Nix users to program their devices after generating FPGA bitstreams using the tools described above (both are already packaged in NIx).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/95867
base-commit: c59ea8b8a0e7f927e7291c14ea6cd1bd3a16ff38
