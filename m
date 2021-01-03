From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: 2.3.5.1 -> 2.4.2
Date: Sun, 03 Jan 2021 12:35:29 +0000
Message-ID: <108251.r560692878@nixpkgs.nixlore.dev>
In-Reply-To: <108251@nixpkgs.nixlore.dev>
References: <108251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108251#pullrequestreview-560692878
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
$ nixpkgs-review pr 108251
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/108251/head:refs/nixpkgs-review/1
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Total 8 (delta 6), reused 6 (delta 6), pack-reused 2
Unpacking objects: 100% (8/8), 755 bytes | 755.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
 + 2e7ccd2c2c9...9139eb5aeeb refs/pull/108251/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-108251/nixpkgs 712830d101d94ae29a2310d91b4d54c0132f5716
Preparing worktree (detached HEAD 712830d101d)
HEAD is now at 712830d101d Merge pull request #108310 from mdlayher/mdl-bump-corerad
$ git merge --no-commit 9139eb5aeeb11cd3bce46f8c8a4984698331b56e
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-108251/build.nix
[3 built, 1 copied (2.3 MiB), 0.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/108251
1 package built:
bowtie2

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-108251/shell.nix

```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
