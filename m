From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib: etc
Date: Fri, 19 Feb 2021 00:22:09 +0000
Message-ID: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In Coq related packages, I defined several generic functions that I
believe are of general interest. I am open to many variations or
renaming of those:

- in `lib.versions`: adding functions `truncate`, `majorMinorPatch`, `isGe`,
  `isLe`, `isGt`, `isLt`, `isEq`, `range`,

- in`lib.preds`: adding functions `true`, `false`,
  `inter`, `union`, `compl`, `diff`, `impl`, and `equal`,

- in `lib.switchs`: adding functions `switch-if` and `switch`,

- in `lib.lists`: adding function `splitList`.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113661
base-commit: 135ba31fa74c8f40bee9807e076c7b889c094c7c
