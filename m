From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.15.1 -> 1.15.2
Date: Tue, 19 Oct 2021 11:31:32 +0000
Message-ID: <142201.c946632133@nixpkgs.nixlore.dev>
In-Reply-To: <142201@nixpkgs.nixlore.dev>
References: <142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142201#issuecomment-946632133
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ nixpkgs-review pr --no-shell --post-result 142201
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/142201/head:refs/nixpkgs-review/1
remote: Enumerating objects: 31, done.
remote: Counting objects: 100% (29/29), done.
remote: Compressing objects: 100% (15/15), done.
remote: Total 31 (delta 15), reused 23 (delta 13), pack-reused 2
Unpacking objects: 100% (31/31), 137.50 KiB | 2.41 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   4949d2930be..a4adda08e0e  master                -> refs/nixpkgs-review/0
 + a3ea43e4912...04e1d2483b1 refs/pull/142201/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/jk/.cache/nixpkgs-review/pr-142201/nixpkgs a4adda08e0ed6ea9dc65d81f77777f228494458b
Preparing worktree (detached HEAD a4adda08e0e)
Updating files: 100% (28383/28383), done.
HEAD is now at a4adda08e0e Merge pull request #142182 from fabaff/bump-flux-led
$ nix-env --option system x86_64-linux -f /home/jk/.cache/nixpkgs-review/pr-142201/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 04e1d2483b15a79937e50cafcc92e2278887c3a7
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/jk/.cache/nixpkgs-review/pr-142201/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
deno (1.15.1 → 1.15.2)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jk/.cache/nixpkgs-review/pr-142201/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/142201

1 package failed to build:
deno

error: build log of '/nix/store/20bzpw186f5rmfcydlpv0ibsjd2jg8r7-deno-1.15.2.drv' is not available
error: build log of '/nix/store/1ndscmqz0rsq1kxxs5agxx212d6hfird-deno-1.15.2' is not available
Posting result comment on https://github.com/NixOS/nixpkgs/pull/142201
```
