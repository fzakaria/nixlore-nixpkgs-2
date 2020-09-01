From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbeans: 12.0 -> 12.1
Date: Tue, 01 Sep 2020 21:44:59 +0000
Message-ID: <96931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96931
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updated to latest release.

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
 asbachb@nixos  ~/dev/src/nix/nixpkgs/pkgs/applications/editors/netbeans   update-netbeans  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/hpsr5c2x5fjh1ad1wmlbnnqmdp8qckc4-nixpkgs-review-2.3.1
copying path '/nix/store/hpsr5c2x5fjh1ad1wmlbnnqmdp8qckc4-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 48, done.
remote: Counting objects: 100% (48/48), done.
remote: Compressing objects: 100% (31/31), done.
remote: Total 55 (delta 32), reused 17 (delta 17), pack-reused 7
Unpacking objects: 100% (55/55), 71.37 KiB | 936.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   44d841f758d..fa50d74be3e  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-69027b0c95f1c6573171e96acfee14bd1e9a46e1-dirty/nixpkgs fa50d74be3e86a25a7da9598bd6a65d000cb4f3b
Preparing worktree (detached HEAD fa50d74be3e)
Updating files: 100% (22596/22596), done.
HEAD is now at fa50d74be3e Merge pull request #93802 from r-ryantm/auto-update/libraw
$ nix-env -f /home/asbachb/.cache/nixpkgs-review/rev-69027b0c95f1c6573171e96acfee14bd1e9a46e1-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96931
base-commit: fa50d74be3e86a25a7da9598bd6a65d000cb4f3b
