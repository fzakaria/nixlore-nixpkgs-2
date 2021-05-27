From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nordic{,-polar}: add Nordic-Polar themes to nordic package and remove nordic-polar
Date: Thu, 27 May 2021 12:30:28 +0000
Message-ID: <124584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124584
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- `nordic`: add the Nordic-Polar themes

  [Nordic-Polar](https://github.com/EliverLara/Nordic-Polar) is the light version of the [Nordic](https://github.com/EliverLara/Nordic) theme. Although the author keeps it in a separate git repository, they are organized in the very same way. They are also distributed together in https://www.pling.com/p/1267246/, the primary site used by the author for distribution.

  Adding Nordic-Polar to the `nordic` package makes maintenance easier.

- `nordic-polar`: remove

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124584
base-commit: bcdb2d69bbbdc44c29db36aec72ef36d6d44fc35
