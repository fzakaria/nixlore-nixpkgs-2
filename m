From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Fri, 23 Jul 2021 05:57:04 +0000
Message-ID: <122828.c885417804@nixpkgs.nixlore.dev>
In-Reply-To: <122828@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#issuecomment-885417804
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
-bash-4.2$ nixpkgs-review pr --post-result 122828
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/122828/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1294, done.
remote: Counting objects: 100% (940/940), done.
remote: Compressing objects: 100% (110/110), done.
remote: Total 1294 (delta 839), reused 900 (delta 821), pack-reused 354
Receiving objects: 100% (1294/1294), 950.90 KiB | 4.59 MiB/s, done.
Resolving deltas: 100% (885/885), completed with 255 local objects.
From https://github.com/NixOS/nixpkgs
   f102bcee7d1..3af210329f8  master                -> refs/nixpkgs-review/0
   4bd0c2ba1ca..f1292a953e5  refs/pull/122828/head -> refs/nixpkgs-review/1
$ git worktree add /home/siraben/.cache/nixpkgs-review/pr-122828-1/nixpkgs 3af210329f8dcbcaac23a9553a21acd5628a672f
Preparing worktree (detached HEAD 3af210329f8)
Updating files: 100% (27107/27107), done.
HEAD is now at 3af210329f8 Merge pull request #131151 from tomfitzhenry/patch-1
$ nix-env --option system x86_64-linux -f /home/siraben/.cache/nixpkgs-review/pr-122828-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff f1292a953e53205ea03b83bde847bf44304d0e6f
Auto-merging pkgs/top-level/all-packages.nix
Removing pkgs/applications/science/misc/openmodelica/update-src-libs-svn.sh
Removing pkgs/applications/science/misc/openmodelica/update-src-libs-git.sh
Removing pkgs/applications/science/misc/openmodelica/src-main.nix
Removing pkgs/applications/science/misc/openmodelica/src-libs-svn.nix
Removing pkgs/applications/science/misc/openmodelica/src-libs-git.nix
Removing pkgs/applications/science/misc/openmodelica/fakegit.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/siraben/.cache/nixpkgs-review/pr-122828-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package removed:
openmodelica (†)

Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/122828

Posting result comment on https://github.com/NixOS/nixpkgs/pull/122828
$ nix-shell /home/siraben/.cache/nixpkgs-review/pr-122828-1/shell.nix
```
