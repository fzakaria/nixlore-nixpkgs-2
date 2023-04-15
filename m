From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Sat, 15 Apr 2023 23:10:21 +0000
Message-ID: <195473.c1509995451@nixpkgs.nixlore.dev>
In-Reply-To: <195473@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#issuecomment-1509995451
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package build on aarch64-darwin
- [ ] executables tested on aarch64-darwin
- [ ] all depending packages build

##### Possible improvements

Unable to build due to a merge conflict.

##### Comments

Result of `nixpkgs-review`

```
➜ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 195473"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/195473/head:refs/nixpkgs-review/1
remote: Enumerating objects: 24, done.
remote: Counting objects: 100% (22/22), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 12 (delta 9), reused 6 (delta 5), pack-reused 0
Unpacking objects: 100% (12/12), 1.54 KiB | 142.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   8f8bb3bb7ed..ed7e3a25a9d  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/yamashita/.cache/nixpkgs-review/pr-195473-1/nixpkgs ed7e3a25a9d964177bd52ff31238bd950dca6807
Preparing worktree (detached HEAD ed7e3a25a9d)
Updating files: 100% (34527/34527), done.
HEAD is now at ed7e3a25a9d Merge pull request #226285 from marsam/update-flexget
$ git merge --no-commit --no-ff 5f78d39caa98d86f1b29caee5733ff4febe0141e
Auto-merging pkgs/applications/audio/spotify/default.nix
CONFLICT (content): Merge conflict in pkgs/applications/audio/spotify/default.nix
Auto-merging pkgs/applications/audio/spotify/update.sh
Automatic merge failed; fix conflicts and then commit the result.
https://github.com/NixOS/nixpkgs/pull/195473 failed to build
$ git worktree prune
```
