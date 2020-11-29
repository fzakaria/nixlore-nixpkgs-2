From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: convert weechat docs to commonmark
Date: Sun, 29 Nov 2020 05:48:39 +0000
Message-ID: <105322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105322
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is essentially an automatic pandoc conversion of the weechat
section in docbook as part of the larger [CommonMark Docs project](https://github.com/NixOS/nixpkgs/projects/37)

I generated the resulting documentation and verified it looks correct to what was previously present at https://nixos.org/manual/nixpkgs/unstable/#sec-weechat 

I also followed https://github.com/NixOS/nixpkgs/issues/105243 by running _prettier_ on the commonmark generated.

![image](https://user-images.githubusercontent.com/605070/100534406-576bd300-31c3-11eb-91e7-fb9333316a0b.png)

fixes #105264

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105322
base-commit: b6bca3d80619f1565ba0ea635b0d38234e41c6bd
