From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perkeep: use sri hash
Date: Thu, 21 Sep 2023 05:54:45 +0000
Message-ID: <256116.r1636959131@nixpkgs.nixlore.dev>
In-Reply-To: <256116@nixpkgs.nixlore.dev>
References: <256116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256116#pullrequestreview-1636959131
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice!

```
$ nixpkgs-review pr 256116
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/256116/head:refs/nixpkgs-review/1
remote: Enumerating objects: 19, done.
remote: Counting objects: 100% (13/13), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 19 (delta 7), reused 5 (delta 3), pack-reused 6
Unpacking objects: 100% (19/19), 18.29 KiB | 231.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   79c4cde07b16..2416ae9b566e  master                -> refs/nixpkgs-review/0
 + 1301f8252526...35279b9a19da refs/pull/256116/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/tom/.cache/nixpkgs-review/pr-256116/nixpkgs 2416ae9b566ef803126e80d6829917116d36e120
Preparing worktree (detached HEAD 2416ae9b566e)
Updating files: 100% (37233/37233), done.
HEAD is now at 2416ae9b566e Merge pull request #256276 from chvp/cleanup/bluej
$ git merge --no-commit --no-ff 35279b9a19dae788d407b3591639c08efd1581d0
Automatic merge went well; stopped before committing as requested
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/256116

$ /nix/store/ggza64x1frk77rcyzlpc3nwwp5v726vf-nix-2.17.0/bin/nix-shell /home/tom/.cache/nixpkgs-review/pr-256116/shell.nix --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/pr-256116/nixpkgs nixpkgs-overlays=/tmp/tmp42oo8rgu
```

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
