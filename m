From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 19.17.9.60 -> 20.5.2.7
Date: Wed, 08 Jul 2020 11:55:20 +0000
Message-ID: <92694.c655472086@nixpkgs.nixlore.dev>
In-Reply-To: <92694@nixpkgs.nixlore.dev>
References: <92694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92694#issuecomment-655472086
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 It's the command given in the PR template

```
[raghav@ch-misc:~/nixpkgs/nixpkgs]$ git status
On branch clickhouse/20.5.2.7
Your branch is up to date with 'origin/clickhouse/20.5.2.7'.

nothing to commit, working tree clean

[raghav@ch-misc:~/nixpkgs/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 70, done.
remote: Counting objects: 100% (70/70), done.
remote: Compressing objects: 100% (21/21), done.
remote: Total 87 (delta 53), reused 59 (delta 49), pack-reused 17
Unpacking objects: 100% (87/87), 331.57 KiB | 1.05 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   cefa2ad525a..143398d7da2  master     -> refs/nixpkgs-review/0
$ git worktree add /home/raghav/.cache/nixpkgs-review/rev-2761377682bdd30de0ceb94407b62e51f1368a4d-dirty-1/nixpkgs 143398d7da2af8c8c1db948e6211e1e1dec3d800
Preparing worktree (detached HEAD 143398d7da2)
Updating files: 100% (22075/22075), done.
HEAD is now at 143398d7da2 Merge pull request #92390 from fionera/add-fuzzel
$ nix-env -f /home/raghav/.cache/nixpkgs-review/rev-2761377682bdd30de0ceb94407b62e51f1368a4d-dirty-1/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
