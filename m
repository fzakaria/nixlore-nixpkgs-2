From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] cudatoolkit_11, cudnn_cudatoolkit_11: 11.1 -> 11.2
Date: Wed, 10 Feb 2021 12:35:21 +0000
Message-ID: <112648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112648
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR bundles a lot of updates and a fix:

- Add `cudatoolkit_11_2` (11.2.1)
- The cudatoolkit_11_1 top-level attribute was missing, add it.
- cudnn_cudatoolkit_11_0: 8.0.2 -> 8.1.0
- Add cudnn_cudatoolkit_11_1 and cudnn_cudatoolkit_11_1,
  which also use CDNN 8.1.0.
- Switch the cudatoolkit_11 and cudnn_cudatoolkit_11 aliases to 11_2 versions.

This PR and #112636 prepare for updating PyTorch to support the latest
GPUs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/112648
base-commit: 17c6edb8da51d11cc75a057c0504185d486e5243
