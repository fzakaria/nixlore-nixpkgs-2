From: "rudolph9" <rudolph9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cue: 0.1.2 -> 0.2.0
Date: Fri, 29 May 2020 20:50:58 +0000
Message-ID: <89185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89185
X-GitHub-Login: rudolph9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New version released

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [NA] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
NixOS/nixpkgs [cue-0.2.0] » nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/vrlz9jf4z0j7ssmnhzhxw8lhlca3cdmv-nixpkgs-review-2.3.1
copying path '/nix/store/vrlz9jf4z0j7ssmnhzhxw8lhlca3cdmv-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 8, done.
remote: Counting objects: 100% (8/8), done.
remote: Total 12 (delta 8), reused 8 (delta 8), pack-reused 4
Unpacking objects: 100% (12/12), 1.96 KiB | 1002.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /home/krudolph/.cache/nixpkgs-review/rev-fb8c034bb60aecf35f5ab5f1430f68aeb284e83a-dirty/nixpkgs 401df90cfa428f4c008686488dcda13a17aac7eb
Preparing worktree (detached HEAD 401df90cfa4)
Updating files: 100% (21808/21808), done.
HEAD is now at 401df90cfa4 Merge pull request #89153 from alapshin/android-studio
$ nix-env -f /home/krudolph/.cache/nixpkgs-review/rev-fb8c034bb60aecf35f5ab5f1430f68aeb284e83a-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89185
base-commit: a7e42e64c86da96a54fec565f6403ac6c3f6adb4
