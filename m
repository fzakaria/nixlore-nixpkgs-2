From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amdvlk: 2020.Q4.4 -> 2020.Q4.5
Date: Thu, 19 Nov 2020 11:48:24 +0000
Message-ID: <104267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104267
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
2020.Q4.4 didn’t age well, here goes 2020.Q4.5 with RX 6800 support: https://github.com/GPUOpen-Drivers/AMDVLK/releases/tag/v-2020.Q4.5

Closure size compared to 2020.Q4.3 (which I still have installed):
/nix/store/nbvkmav524q20z0j1gm49xkda3yzl54d-amdvlk-2020.Q4.3      103230952 (~98.4 MiB)
/nix/store/da87cbkih1r856b96x3il2mgq9kkgym7-amdvlk-2020.Q4.5      104152552 (~99.3 MiB)

i686 version
/nix/store/64xxlxvy64fm59x96s6nka1xslxidp62-amdvlk-2020.Q4.3      108721400 (~103.7 MiB)
/nix/store/ziiyvi9xvl06yxdyh3xjh02fvqq4yvyr-amdvlk-2020.Q4.5      109737208 (~104.7 MiB)

###### Things done

- [x] Tested vkcube and Dota 2
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104267
base-commit: 15fb3be1c0e2ffde6cbf298203210cf56e79e95c
