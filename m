From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vkBasalt: init at 0.3.2.4
Date: Wed, 27 Jan 2021 01:35:40 +0000
Message-ID: <110904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110904
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes #84684

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  No binary files, tested through use of Vulkan games
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Examples
#### The Legend of Zelda: Breath of the Wild with [Glitch](https://github.com/crosire/reshade-shaders/blob/891aca49c57c7e2178c16f27e7aa812c58a4998f/Shaders/Glitch.fx) shader:
![glitch](https://user-images.githubusercontent.com/382041/105929164-fde22200-6014-11eb-8ada-88e8b38e2f34.png)

#### Phasmophobia with [FilmGrain](https://github.com/crosire/reshade-shaders/blob/891aca49c57c7e2178c16f27e7aa812c58a4998f/Shaders/FilmGrain.fx), [Sepia](https://github.com/crosire/reshade-shaders/blob/891aca49c57c7e2178c16f27e7aa812c58a4998f/Shaders/Sepia.fx) & [Vignette](https://github.com/crosire/reshade-shaders/blob/891aca49c57c7e2178c16f27e7aa812c58a4998f/Shaders/Vignette.fx) shaders:
![phasmophobia-small](https://user-images.githubusercontent.com/382041/105929385-7517b600-6015-11eb-9ee3-9d5b2aa79fcf.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110904
base-commit: 0b5fd3b7847445f3683ff60c8b896a7f2adc3b0e
