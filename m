From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] hadoop: security updates
Date: Wed, 13 Jul 2022 11:13:18 +0000
Message-ID: <181344.c1183090664@nixpkgs.nixlore.dev>
In-Reply-To: <181344@nixpkgs.nixlore.dev>
References: <181344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181344#issuecomment-1183090664
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 181344"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs release-22.05:refs/nixpkgs-review/0 pull/181344/head:refs/nixpkgs-review/1
$ git worktree add /home/illustris/.cache/nixpkgs-review/pr-181344-2/nixpkgs 365e1b3a859281cf11b94f87231adeabbdd878a2
Preparing worktree (detached HEAD 365e1b3a859)
Updating files: 100% (30663/30663), done.
HEAD is now at 365e1b3a859 Merge #180752: staging-next-22.05 - iteration 4
$ git merge --no-commit --no-ff 8eee2ef95db2f820aa6c6f75f01e9f1010bda2cd
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/illustris/.cache/nixpkgs-review/pr-181344-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/181344

2 packages marked as broken and skipped:
spark2 spark_2_4

10 packages built:
hadoop hadoop2 hadoop_3_2 pig python310Packages.dask-yarn python310Packages.skein python39Packages.dask-yarn python39Packages.skein spark spark_3_1

$ nix-shell /home/illustris/.cache/nixpkgs-review/pr-181344-2/shell.nix
```
