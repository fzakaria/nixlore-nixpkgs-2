From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbeans: 12.3 -> 12.4
Date: Sat, 22 May 2021 23:41:32 +0000
Message-ID: <124084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124084
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to most recent version.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
 asbachb@nixo-t14s  ~/dev/src/nix/nixpkgs   update/netbeans  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 14, done.
remote: Counting objects: 100% (14/14), done.
remote: Compressing objects: 100% (11/11), done.
remote: Total 14 (delta 3), reused 5 (delta 1), pack-reused 0
Unpacking objects: 100% (14/14), 158.59 KiB | 599.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   fd6370f9e7c..31601a5977f  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-8ae07acb1e722ba6c0a8b53928fd2adb4e9e9614-dirty/nixpkgs 31601a5977f7bf765ea4b6e3fc99ac10f5e9be4a
Preparing worktree (detached HEAD 31601a5977f)
Updating files: 100% (26079/26079), done.
HEAD is now at 31601a5977f python3Packages.aiohomekit: 0.2.61 -> 0.2.62
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-8ae07acb1e722ba6c0a8b53928fd2adb4e9e9614-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124084
base-commit: 31601a5977f7bf765ea4b6e3fc99ac10f5e9be4a
