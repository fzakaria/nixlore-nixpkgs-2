From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] docker: 2.10.9 -> 20.10.14 (for glibc 2.34 compatiblity!)
Date: Fri, 29 Apr 2022 13:10:23 +0000
Message-ID: <170900.c1113293160@nixpkgs.nixlore.dev>
In-Reply-To: <170900@nixpkgs.nixlore.dev>
References: <170900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170900#issuecomment-1113293160
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is also happy:

```
❯ nixpkgs-review pr 170900
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs release-21.11:refs/nixpkgs-review/0 pull/170900/head:refs/nixpkgs-review/1
$ git worktree add /home/julian/.cache/nixpkgs-review/pr-170900-2/nixpkgs 837913deb2a4f21cfa8f2cb2f72ba5fae39b7e40
Preparing worktree (detached HEAD 837913deb2a4)
Updating files: 100% (29051/29051), done.
HEAD is now at 837913deb2a4 Merge pull request #170759 from NixOS/backport-169937-to-release-21.11
$ git merge --no-commit --no-ff 4f66697ff43753b55f68311c0839b6d27c133e62
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/julian/.cache/nixpkgs-review/pr-170900-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/170900

12 packages built:
charliecloud docker docker-client docker-gc fn-cli grype nvidia-docker out-of-tree pipework python38Packages.jupyter-repo2docker python39Packages.jupyter-repo2docker tarsum

$ nix-shell /home/julian/.cache/nixpkgs-review/pr-170900-2/shell.nix
```
