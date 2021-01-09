From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.aiostream: init at 0.4.1
Date: Sat, 09 Jan 2021 05:13:14 +0000
Message-ID: <108829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108829
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
url: https://github.com/vxgmichel/aiostream
stars: 290
test coverage: 100%

seems like a pretty good library, and i was surprised to see we didn't have it already

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
$ nixpkgs-review rev 0383c9c32dd --no-shell

Updating 99264011def..0383c9c32dd
Fast-forward
 pkgs/development/python-modules/aiostream/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix                    |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiostream/default.nix

3 packages added:
python37Packages.aiostream (init at 0.4.1) python38Packages.aiostream (init at 0.4.1) python39Packages.aiostream (init at 0.4.1)

3 packages built:
python37Packages.aiostream python38Packages.aiostream python39Packages.aiostream
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108829
base-commit: 99264011def796166029ef3f69a2d355396fe67d
