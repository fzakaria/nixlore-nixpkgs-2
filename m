From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.mock-open: 1.3.1 -> 1.4.0
Date: Sun, 20 Sep 2020 09:24:48 +0000
Message-ID: <98313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98313
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- ZHF: #97479 (1.3.1 -> 1.3.2) e3aa742
  - mock-open 1.3.1 had [failing tests](https://hydra.nixos.org/build/126789024/nixlog/1) on Python &ge; 3.7 (nivbend/mock-open#7) that were fixed with 1.3.2 (nivbend/mock-open@2da5008fa55997d5fbf4aff5ec4679a548a587ec)
- upgrade to latest upstream release (1.3.2 -> 1.4.0) f19d0ea
  - requires patch for nivbend/mock-open#10 for Python 2.7

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
  - :x: `meta.maintainers` is **not** set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98313
base-commit: b83824d9c4c1900633943101fba5b0cf8d81fa68
