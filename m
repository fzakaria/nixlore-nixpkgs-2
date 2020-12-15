From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] r8125: 9.003.05 -> 9.004.01
Date: Tue, 15 Dec 2020 00:25:36 +0000
Message-ID: <106936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106936
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Initially, I made a github mirror for r8125 when I submitted the original r8125 PR.
Turns out there was another mirror that was made for the AUR, so I used that instead (to avoid duplication of effort).
As of recently (2020-11-02), [r8125 no longer exists on the AUR](https://repology.org/project/r8125/history) (~~not sure why either~~ see edit).
[I tried contacting the maintainer of the AUR repo but to no avail.](https://github.com/ibmibmibm/r8125/issues/2)

In this patch, I changed the derivation to use my original repo instead.

Edit: [apparently the r8125 AUR package was deleted because it's now included in Linux >=5.9.1](https://lists.archlinux.org/pipermail/aur-requests/2020-October/045793.html)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106936
base-commit: 270e99600d656f47b49c1542b14c544a454c0132
