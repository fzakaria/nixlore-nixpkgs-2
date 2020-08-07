From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.03] openjdk: 8u222 -> 8u265
Date: Fri, 07 Aug 2020 14:23:31 +0000
Message-ID: <94868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94868
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
✘ asbachb@nixos  ~/dev/src/nix/nixpkgs   backport/openjdk8  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 85, done.
remote: Counting objects: 100% (85/85), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 88 (delta 76), reused 78 (delta 75), pack-reused 3
Unpacking objects: 100% (88/88), 12.82 KiB | 397.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   588940d405d..066c604eec6  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-a3d104acfe7f3776779bfbdbb05ad4a035475303-dirty/nixpkgs 066c604eec6089e25aa5c4cc933decebdf8aa626
Preparing worktree (detached HEAD 066c604eec6)
Updating files: 100% (22333/22333), done.
HEAD is now at 066c604eec6 Merge pull request #94867 from Mic92/nixos-whitespace
$ nix-env -f /home/asbachb/.cache/nixpkgs-review/rev-a3d104acfe7f3776779bfbdbb05ad4a035475303-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94868
base-commit: 4364ff933ebec0ef856912b182f4f9272aa7f98f
