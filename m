From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wip: openjdk: 8u242b08 -> 8u265b01
Date: Sun, 02 Aug 2020 21:20:42 +0000
Message-ID: <94573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94573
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
 asbachb@nixos  ~/dev/src/nix/nixpkgs/pkgs/development/compilers/openjdk   update-java8  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 483, done.
remote: Counting objects: 100% (483/483), done.
remote: Total 774 (delta 483), reused 483 (delta 483), pack-reused 291
Receiving objects: 100% (774/774), 204.71 KiB | 1.15 MiB/s, done.
Resolving deltas: 100% (575/575), completed with 192 local objects.
From https://github.com/NixOS/nixpkgs
   ad7c4e495a4..f9b0bc3f297  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-22f9798bcbed6fb692e54bca5748fa8b0311d78f-dirty/nixpkgs f9b0bc3f2972a09c0abda75c1d2f6148858ab7c2
Preparing worktree (detached HEAD f9b0bc3f297)
Updating files: 100% (22285/22285), done.
HEAD is now at f9b0bc3f297 rss2email: 3.12 -> 3.12.1
$ nix-env -f /home/asbachb/.cache/nixpkgs-review/rev-22f9798bcbed6fb692e54bca5748fa8b0311d78f-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94573
base-commit: 3c155bb20c96cf8475670a488a0e22f0b388b6a2
