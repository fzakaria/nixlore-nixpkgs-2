From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.6.3 -> 0.6.4; pythonPackages.matrix-nio: 0.12.0 -> 0.14.1
Date: Wed, 01 Jul 2020 18:39:27 +0000
Message-ID: <91968.c652583613@nixpkgs.nixlore.dev>
In-Reply-To: <91968@nixpkgs.nixlore.dev>
References: <91968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91968#issuecomment-652583613
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[colemickens@aarch64:~/nixpkgs]$ nixpkgs-review rev c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/colemickens/.cache/nixpkgs-review/rev-c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b-1/nixpkgs 55668eb671b915b49bcaaeec4518cc49d8de0a99
Preparing worktree (detached HEAD 55668eb671b)
Updating files: 100% (22017/22017), done.
HEAD is now at 55668eb671b inxi: 3.1.03-1 -> 3.1.04-1
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b-1/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages updated:
pantalaimon (0.6.3 → 0.6.4) python37Packages.matrix-nio (0.12.0 → 0.14.1) python38Packages.matrix-nio (0.12.0 → 0.14.1) python3.8-weechat-matrix

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/colemickens/.cache/nixpkgs-review/rev-c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b-1/build.nix
[8 built, 51 copied (99.7 MiB), 25.3 MiB DL]
4 packages built:
pantalaimon python37Packages.matrix-nio python38Packages.matrix-nio weechatScripts.weechat-matrix

$ nix-shell /home/colemickens/.cache/nixpkgs-review/rev-c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-c2d10d5d584ef4f5cef4054dbb574e7fe5a6125b-1]$
```
