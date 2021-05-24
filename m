From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nord-nvim: init at 2021-05-22 and vimPlugins.moonlight-nvim: init at 2021-05-22
Date: Mon, 24 May 2021 03:30:05 +0000
Message-ID: <124220.c846706811@nixpkgs.nixlore.dev>
In-Reply-To: <124220@nixpkgs.nixlore.dev>
References: <124220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124220#issuecomment-846706811
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 124220"` ran on macOS 10.15.7
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/124220/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 * [new ref]                 refs/pull/124220/head -> refs/nixpkgs-review/1
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
warning: The last gc run reported the following. Please correct the root cause
and remove .git/gc.log.
Automatic cleanup will not be performed until the file is removed.

fatal: bad object worktrees/nixpkgs/HEAD
fatal: failed to run repack

$ git worktree add /Users/rpearce/.cache/nixpkgs-review/pr-124220/nixpkgs fd26001eadb620de4d08e98121ab71ff99fed066
Preparing worktree (detached HEAD fd26001eadb)
Updating files: 100% (26156/26156), done.
HEAD is now at fd26001eadb Merge pull request #123304 from SuperSandro2000/pihole-exporter
$ nix-env --option system x86_64-darwin -f /Users/rpearce/.cache/nixpkgs-review/pr-124220/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 2bf8188db2faa012ce1b9a7f96e0071e52064f30
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/rpearce/.cache/nixpkgs-review/pr-124220/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
vimPlugins.moonlight-nvim (init at 2021-05-16) vimPlugins.nord-nvim (init at 2021-05-22)

1 package updated:
spacevim

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/rpearce/.cache/nixpkgs-review/pr-124220/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/124220

3 packages built:
spacevim vimPlugins.moonlight-nvim vimPlugins.nord-nvim

$ nix-shell /Users/rpearce/.cache/nixpkgs-review/pr-124220/shell.nix
```
