From: "arbourd" <arbourd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: 1.27.0 -> 1.27.1
Date: Wed, 08 Dec 2021 23:47:44 +0000
Message-ID: <149747.c989318978@nixpkgs.nixlore.dev>
In-Reply-To: <149747@nixpkgs.nixlore.dev>
References: <149747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149747#issuecomment-989318978
X-GitHub-Login: arbourd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/149747/head:refs/nixpkgs-review/1
$ git worktree add /Users/dylan/.cache/nixpkgs-review/pr-149747-1/nixpkgs 39258474a14beaca55e4de725153a3c65143ac71
Preparing worktree (detached HEAD 39258474a14)
Updating files: 100% (29142/29142), done.
HEAD is now at 39258474a14 Merge pull request #149505 from thiagokokada/bump-sm64ex
$ nix-env --option system x86_64-darwin -f /Users/dylan/.cache/nixpkgs-review/pr-149747-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 6fc4083c11c552cab61d151013947cfb80d36825
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/dylan/.cache/nixpkgs-review/pr-149747-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
cloud-sql-proxy (1.27.0 → 1.27.1)

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/dylan/.cache/nixpkgs-review/pr-149747-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/149747

1 package built:
cloud-sql-proxy

$ nix-shell /Users/dylan/.cache/nixpkgs-review/pr-149747-1/shell.nix
```
