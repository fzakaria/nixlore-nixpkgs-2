From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Update ROCm to 3.9.0
Date: Tue, 03 Nov 2020 08:17:50 +0000
Message-ID: <102602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102602
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates the ROCm OpenCL stack

- rocm-thunk: 3.8.0 -> 3.9.0
- llvmPackages_rocm: 3.8.0 -> 3.9.0
- rocm-device-libs: 3.8.0 -> 3.9.0
- rocm-runtime: 3.8.0 -> 3.9.0
- rocm-comgr: 3.8.0 -> 3.9.0
- rocm-cmake: 3.8.0 -> 3.9.0
- rocclr: 3.8.0 -> 3.9.0
- rocm-opencl-runtime: 3.8.0 -> 3.9.0
- rocm-smi: 3.8.0 -> 3.9.0

cc: @acowley @flakebi

My RX580 is still on the shelf, so would appreciate a test on real hardware.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102602
base-commit: 27e4b4df9502cf045ec858652b52991a77c84b97
