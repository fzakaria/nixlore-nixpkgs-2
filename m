From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.6.3 -> 0.6.4; pythonPackages.matrix-nio: 0.12.0 -> 0.14.1
Date: Thu, 02 Jul 2020 22:40:36 +0000
Message-ID: <91968.c653248770@nixpkgs.nixlore.dev>
In-Reply-To: <91968@nixpkgs.nixlore.dev>
References: <91968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91968#issuecomment-653248770
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[colemickens@aarch64:~/nixpkgs]$ nixpkgs-review rev dda7c9c459a
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   fd2f00633c8..83eb5ed90c6  master     -> refs/nixpkgs-review/0
$ git worktree add /home/colemickens/.cache/nixpkgs-review/rev-dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f/nixpkgs 83eb5ed90c6d9697d26740c28baaffe9a11cafd4
Preparing worktree (detached HEAD 83eb5ed90c6)
Updating files: 100% (22015/22015), done.
HEAD is now at 83eb5ed90c6 Merge pull request #91927 from jojosch/mycli-1.21.1
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages updated:
pantalaimon (0.6.3 → 0.6.5) python37Packages.matrix-nio (0.12.0 → 0.14.1) python38Packages.matrix-nio (0.12.0 → 0.14.1) python3.8-weechat-matrix

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/colemickens/.cache/nixpkgs-review/rev-dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f/build.nix
4 packages built:
pantalaimon python37Packages.matrix-nio python38Packages.matrix-nio weechatScripts.weechat-matrix

$ nix-shell /home/colemickens/.cache/nixpkgs-review/rev-dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-dda7c9c459a24b5429dc98ed3eea6c99f4d1e43f]$
```

Should be good to go.
