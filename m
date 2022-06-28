From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: security updates
Date: Tue, 28 Jun 2022 17:20:39 +0000
Message-ID: <179461.c1169011943@nixpkgs.nixlore.dev>
In-Reply-To: <179461@nixpkgs.nixlore.dev>
References: <179461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179461#issuecomment-1169011943
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@desktop:~/src/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 179461"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/179461/head:refs/nixpkgs-review/1
remote: Enumerating objects: 41, done.
remote: Counting objects: 100% (40/40), done.
remote: Compressing objects: 100% (19/19), done.
remote: Total 25 (delta 21), reused 9 (delta 6), pack-reused 0
Unpacking objects: 100% (25/25), 3.03 KiB | 387.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   0646a9b3ab5..3cff3f75b4b  master     -> refs/nixpkgs-review/0
$ git worktree add /home/illustris/.cache/nixpkgs-review/pr-179461-1/nixpkgs 3cff3f75b4b951a7e24da086e78c172ec482cea9
Preparing worktree (detached HEAD 3cff3f75b4b)
Updating files: 100% (30891/30891), done.
HEAD is now at 3cff3f75b4b Merge pull request #166340 from max-privatevoid/patch-6
$ git merge --no-commit --no-ff 5c09b9246c4e763fbc3e7a11a737369167f2a3c8
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/illustris/.cache/nixpkgs-review/pr-179461-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/179461

2 packages marked as broken and skipped:
spark2 spark_2_4

10 packages built:
hadoop hadoop2 hadoop_3_2 pig python310Packages.dask-yarn python310Packages.skein python39Packages.dask-yarn python39Packages.skein spark spark_3_1
```
