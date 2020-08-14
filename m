From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wxGTK31: 3.1.3 -> 3.1.4
Date: Fri, 14 Aug 2020 23:04:09 +0000
Message-ID: <95460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95460
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
❯ nixpkgs-review rev e00baf6b52db9f377d1f444ec985f61f53f30c53                                                                                                                                                                                  nixpkgs-review 
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/thiago/.cache/nixpkgs-review/rev-e00baf6b52db9f377d1f444ec985f61f53f30c53/nixpkgs d22cd376e501df3012f208488b9ff12384efffc6
Preparing worktree (detached HEAD d22cd376e50)
HEAD is now at d22cd376e50 Merge pull request #95161 from lf-/patch-1
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-e00baf6b52db9f377d1f444ec985f61f53f30c53/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit e00baf6b52db9f377d1f444ec985f61f53f30c53
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-e00baf6b52db9f377d1f444ec985f61f53f30c53/nixpkgs -qaP --xml --out-path --show-trace --meta
12 packages updated:
cubicsdr diff-pdf grandorgue kicad-unstable kicad-unstable-small prusa-slicer prusa-slicer pwsafe treesheets wxHexEditor wxGTK31-gtk3 (3.1.3 → 3.1.4) wxGTK31 (3.1.3 → 3.1.4)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/rev-e00baf6b52db9f377d1f444ec985f61f53f30c53/build.nix
[15 built, 73 copied (1031.3 MiB), 249.2 MiB DL]
11 packages built:
cubicsdr diff-pdf grandorgue kicad-unstable kicad-unstable-small prusa-slicer pwsafe treesheets wxGTK31 wxGTK31-gtk3 wxhexeditor
```
###### Motivation for this change

Update WxWidgets to 3.1.4

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95460
base-commit: 7bfde4b33400c1a9b5655a5b13960011a0d6740c
