From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifiStable: 5.12.72 -> 5.13.29
Date: Fri, 12 Jun 2020 06:48:01 +0000
Message-ID: <90173.c643098773@nixpkgs.nixlore.dev>
In-Reply-To: <90173@nixpkgs.nixlore.dev>
References: <90173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90173#issuecomment-643098773
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review passed:
```
> nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-0693bed8eea074db1a052bbebe14e71b4994d774/nixpkgs dbdc5af9e8145dbc7ffe71cf1c7287d7497f1c16
Preparing worktree (detached HEAD dbdc5af9e81)
Updating files: 100% (21848/21848), done.
HEAD is now at dbdc5af9e81 discord-canary: 0.0.103 -> 0.0.104
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-0693bed8eea074db1a052bbebe14e71b4994d774/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 0693bed8eea074db1a052bbebe14e71b4994d774
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-0693bed8eea074db1a052bbebe14e71b4994d774/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
unifi (5.12.72 → 5.13.29)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-0693bed8eea074db1a052bbebe14e71b4994d774/build.nix
[2 built, 1 copied (7.3 MiB), 1.3 MiB DL]
1 package built:
unifi

$ nix-shell /home/cole/.cache/nixpkgs-review/rev-0693bed8eea074db1a052bbebe14e71b4994d774/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-0693bed8eea074db1a052bbebe14e71b4994d774]$
```
