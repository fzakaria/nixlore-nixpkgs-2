From: "d4hines" <d4hines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.irmin: 2.6.0 -> 2.7.1
Date: Tue, 06 Jul 2021 12:55:15 +0000
Message-ID: <129434.c874734372@nixpkgs.nixlore.dev>
In-Reply-To: <129434@nixpkgs.nixlore.dev>
References: <129434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129434#issuecomment-874734372
X-GitHub-Login: d4hines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the expected output is but I ran the `nixpkgs-review` command and got this output (seems like there's no error message):
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 10 (delta 2), reused 5 (delta 2), pack-reused 0
Unpacking objects: 100% (10/10), 11.91 KiB | 11.91 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   4116dd8256a..f51caec3fc1  master     -> refs/nixpkgs-review/0
$ git worktree add /home/d4hines/.cache/nixpkgs-review/rev-291b3ff5af268eb7a656bb11c73f2fe535ea2170-dirty/nixpkgs f51caec3fc179127011da5568d572f096971ac63
Preparing worktree (detached HEAD f51caec3fc1)
HEAD is now at f51caec3fc1 Merge pull request #129420 from fabaff/bump-exploitdb
$ nix-env -f /home/d4hines/.cache/nixpkgs-review/rev-291b3ff5af268eb7a656bb11c73f2fe535ea2170-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
