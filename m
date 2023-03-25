From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 25 Mar 2023 20:14:20 +0000
Message-ID: <153072.c1483912693@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1483912693
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflict

```
lucasew@riverwood ~/WORKSPACE/nixpkgs 0$  nix run nixpkgs#nixpkgs-review -- pr --post-result 153072
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/153072/head:refs/nixpkgs-review/1
remote: Enumerating objects: 36133, done.
remote: Counting objects: 100% (12594/12594), done.
remote: Compressing objects: 100% (24/24), done.
remote: Total 36133 (delta 12580), reused 12572 (delta 12570), pack-reused 23539
Receiving objects: 100% (36133/36133), 30.29 MiB | 1.30 MiB/s, done.
Resolving deltas: 100% (23208/23208), completed with 3745 local objects.
From https://github.com/NixOS/nixpkgs
   10181346e6d..8af7032afaa  master                -> refs/nixpkgs-review/0
 + 22d230be61d...a312461214a refs/pull/153072/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/lucasew/.cache/nixpkgs-review/pr-153072/nixpkgs 8af7032afaad219c0c37dd3d50171f73d37002a4
Preparing worktree (detached HEAD 8af7032afaa)
Updating files: 100% (34072/34072), done.
HEAD is now at 8af7032afaa Merge pull request #223049 from trofi/xorg.mkfontscale-update
$ git merge --no-commit --no-ff a312461214aa64253b74bd31f0d4a32cd029a932
Auto-merging nixos/modules/module-list.nix
Auto-merging pkgs/top-level/aliases.nix
CONFLICT (content): Merge conflict in pkgs/top-level/aliases.nix
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge failed; fix conflicts and then commit the result.
https://github.com/NixOS/nixpkgs/pull/153072 failed to build
$ git worktree prune
```
