From: "alexandre-lavoie" <alexandre-lavoie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] CorsixTH
Date: Mon, 24 May 2021 18:57:38 +0000
Message-ID: <124286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286
X-GitHub-Login: alexandre-lavoie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a Nix port for the [CorsixTH](https://github.com/CorsixTH/CorsixTH). This has been developed in https://github.com/CorsixTH/CorsixTH/pull/1881 and accepted by maintainers on CorsixTH branch. This PR makes minor changes to fit Nixpkgs guidelines.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124286
base-commit: 7a47055a0f00b224e9fc4d555834b2dea66dcfa8
