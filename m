From: "fasheng" <fasheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hashcat: Fix OpenCL support for ROCm
Date: Mon, 22 Feb 2021 02:20:54 +0000
Message-ID: <113968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113968
X-GitHub-Login: fasheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix OpenCL issue like darktable did.

Confirm that `hashcat -b -m 2500` can be successfully executed on ROCm/RX 580.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-c\
onf-file) on non-NixOS linux)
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

@danieldk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113968
base-commit: 081b53c2ca07626dd751cd8fbfd4b001b747fae3
