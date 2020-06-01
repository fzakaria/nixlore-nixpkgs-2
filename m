From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firmwareLinuxNonfree: 2020-01-22 -> 2020-05-19
Date: Mon, 01 Jun 2020 13:21:06 +0000
Message-ID: <89307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89307
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Contains navi14 firmware that is part of the amdgpu 20.10 release (https://www.amd.com/en/support/kb/release-notes/rn-amdgpu-unified-linux-20-10). This is needed for the latest 5.6 kernel to support 5500XT/5600XT/5700XT. This firmware isn't currently in 2020-01-22, so when I use `linuxPackages_latest` on 20.03 I get the error `psp v11.0: Failed to load firmware "amdgpu/navi14_ta.bin"`.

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89307
base-commit: 19dab239bbbf26c5eb1694c4e4d4de473da99dc5
