From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.denonavr: 0.8.1 -> 0.9.3
Date: Fri, 03 Jul 2020 18:54:10 +0000
Message-ID: <92208.c653649661@nixpkgs.nixlore.dev>
In-Reply-To: <92208@nixpkgs.nixlore.dev>
References: <92208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92208#issuecomment-653649661
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[colemickens@aarch64:~/nixpkgs]$ nixpkgs-review rev 0b75b8fe570b282bd31bcbaec97b58eb4d701504
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 51, done.
remote: Counting objects: 100% (51/51), done.
remote: Compressing objects: 100% (31/31), done.
remote: Total 67 (delta 26), reused 25 (delta 18), pack-reused 16
Unpacking objects: 100% (67/67), 260.65 KiB | 2.33 MiB/s, done.
From https://github.com/NixOS/nixpkgs
...
$ git worktree add /home/colemickens/.cache/nixpkgs-review/rev-0b75b8fe570b282bd31bcbaec97b58eb4d701504/nixpkgs f7c7509ecd0a49a2a7402cebb89351166bb136d2
Preparing worktree (detached HEAD f7c7509ecd0)
Updating files: 100% (22019/22019), done.
HEAD is now at f7c7509ecd0 Merge pull request #91655 from davegallant/master
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-0b75b8fe570b282bd31bcbaec97b58eb4d701504/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 0b75b8fe570b282bd31bcbaec97b58eb4d701504
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-0b75b8fe570b282bd31bcbaec97b58eb4d701504/nixpkgs -qaP --xml --out-path --show-trace --meta
3 packages updated:
python27Packages.denonavr (0.8.1 → 0.9.3) python37Packages.denonavr (0.8.1 → 0.9.3) python38Packages.denonavr (0.8.1 → 0.9.3)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/colemickens/.cache/nixpkgs-review/rev-0b75b8fe570b282bd31bcbaec97b58eb4d701504/build.nix
[3 built, 35 copied (20.3 MiB), 3.7 MiB DL]
3 packages built:
python27Packages.denonavr python37Packages.denonavr python38Packages.denonavr

$ nix-shell /home/colemickens/.cache/nixpkgs-review/rev-0b75b8fe570b282bd31bcbaec97b58eb4d701504/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-0b75b8fe570b282bd31bcbaec97b58eb4d701504]$
```
