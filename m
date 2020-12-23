From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.10.1 -> 0.11.0
Date: Wed, 23 Dec 2020 12:04:21 +0000
Message-ID: <107401.c750229259@nixpkgs.nixlore.dev>
In-Reply-To: <107401@nixpkgs.nixlore.dev>
References: <107401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107401#issuecomment-750229259
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 

I try several times with `nixpkgs-review` and the return code is still `0`, may you provide more about this.  Thanks.
```bash
$ nixpkgs-review pr -p gitAndTools.gitui 107401
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/107401/head:refs/nixpkgs-review/1
$ git worktree add /home/yanganto/.cache/nixpkgs-review/pr-107401-4/nixpkgs b67ba0bfcc714453cdeb8d713e35751eb8b4c8f4
Preparing worktree (detached HEAD b67ba0bfcc7)
HEAD is now at b67ba0bfcc7 Merge pull request #107413 from 0x4A6F/master-dasel-upgrade
$ git merge --no-commit 044cd65ef0559481eeb1750a0335bb9445fdc130
Automatic merge went well; stopped before committing as requested
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/yanganto/.cache/nixpkgs-review/pr-107401-4/build.nix
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/107401

1 package built:
gitAndTools.gitui

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix-shell /home/yanganto/.cache/nixpkgs-review/pr-107401-4/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-107401-4]$ echo $?
0
```
