From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.6.3 -> 0.6.4; pythonPackages.matrix-nio: 0.12.0 -> 0.14.1
Date: Thu, 02 Jul 2020 22:34:29 +0000
Message-ID: <91968.c653247275@nixpkgs.nixlore.dev>
In-Reply-To: <91968@nixpkgs.nixlore.dev>
References: <91968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91968#issuecomment-653247275
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[colemickens@aarch64:~/nixpkgs]$ nixpkgs-review rev 4befe00445e
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/colemickens/.cache/nixpkgs-review/rev-4befe00445e5a1f6cf29352f9f4d07676636074a/nixpkgs fd2f00633c8a976cd5d0fb1a9f357452ad90b77a
Preparing worktree (detached HEAD fd2f00633c8)
Updating files: 100% (22015/22015), done.
HEAD is now at fd2f00633c8 Merge pull request #92058 from r-ryantm/auto-update/nuspell
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-4befe00445e5a1f6cf29352f9f4d07676636074a/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 4befe00445e5a1f6cf29352f9f4d07676636074a
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-4befe00445e5a1f6cf29352f9f4d07676636074a/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages updated:
pantalaimon (0.6.3 → 0.6.5) python37Packages.matrix-nio (0.12.0 → 0.14.1) python38Packages.matrix-nio (0.12.0 → 0.14.1) python3.8-weechat-matrix

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/colemickens/.cache/nixpkgs-review/rev-4befe00445e5a1f6cf29352f9f4d07676636074a/build.nix
[2 built, 0.0 MiB DL]
4 packages built:
pantalaimon python37Packages.matrix-nio python38Packages.matrix-nio weechatScripts.weechat-matrix

$ nix-shell /home/colemickens/.cache/nixpkgs-review/rev-4befe00445e5a1f6cf29352f9f4d07676636074a/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-4befe00445e5a1f6cf29352f9f4d07676636074a]$
```

This rev (https://github.com/NixOS/nixpkgs/commit/4befe00445e5a1f6cf29352f9f4d07676636074a) passes `nixpkgs-review`, has no manual patch for version since it uses the latest Pantalaimon. I am going to force push once more to get rid of a whitespace error, but I'm not going to run nixpkgs-review again.
