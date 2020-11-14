From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [20.09] mupdf: 1.17.0 -> 1.18.0, pymupdf: 1.17.6 -> 1.18.0, llpp 32 -> 33, zathura: 0.4.5 -> 0.4.7
Date: Sat, 14 Nov 2020 22:02:14 +0000
Message-ID: <103845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103845
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a squashed backport of https://github.com/NixOS/nixpkgs/pull/100441 and https://github.com/NixOS/nixpkgs/pull/103727

mupdf:
fixes CVE-2017-5991
fixes CVE-2020-26519
also drops the patch for shared libs (not needed anymore)
(cherry picked from commit 2b04dca238f64f089c16aa279c90ee0e7f0173a4)

mupdf: adopt post-release bugfix-patches from upstream
(cherry picked from commit 4a6235fcd6a666f99297f7bccf7ccdd352558d39)

pymupdf: 1.17.6 -> 1.18.0
(cherry picked from commit 5fd2f39726322f98d08c87903fb5f70c145ed1a2)

llpp: 32 -> 33
(cherry picked from commit 28e63e049e13739d68120e3a72ef253113f17b23)

mupdf: mark 1.17 as insecure but as still required as dependency
(cherry picked from commit 70e16bce7ab58829e710e75435f0112b88c75aeb)

zathura: 0.4.5 -> 0.4.7
(cherry picked from commit 3c3f70cdce34aa001154707d7833f0e48fa27a19)

zathura-pdf-mupdf: 0.3.5 -> 0.3.6, fix linking
(cherry picked from commit 2606a28a3a50e9bc6a175d32bc6c59de7722c65c)

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103845
base-commit: 879bc29f7605c2e49798a1b26e2a0dacaa93671f
