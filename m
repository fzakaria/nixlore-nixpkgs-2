From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Sun, 03 Jan 2021 12:27:40 +0000
Message-ID: <108309.r560692349@nixpkgs.nixlore.dev>
In-Reply-To: <108309@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#pullrequestreview-560692349
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
$ nixpkgs-review pr 108309
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/108309/head:refs/nixpkgs-review/1
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 12 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (12/12), 13.63 KiB | 4.54 MiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   4d0e996b71d..712830d101d  master                -> refs/nixpkgs-review/0
 + 9d0164d53d4...a1e9a94785c refs/pull/108309/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-108309/nixpkgs 712830d101d94ae29a2310d91b4d54c0132f5716
Preparing worktree (detached HEAD 712830d101d)
HEAD is now at 712830d101d Merge pull request #108310 from mdlayher/mdl-bump-corerad
$ git merge --no-commit a1e9a94785cf885487d823790aa82dc82fe5924c
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-108309/build.nix
[3 built, 21 copied (127.9 MiB), 22.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/108309
1 package built:
imv

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-108309/shell.nix

```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
