From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bravia-tv: 1.0.1 -> 1.0.5
Date: Fri, 12 Jun 2020 06:41:10 +0000
Message-ID: <90171.c643096059@nixpkgs.nixlore.dev>
In-Reply-To: <90171@nixpkgs.nixlore.dev>
References: <90171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90171#issuecomment-643096059
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review was good:
```
> nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 73, done.
remote: Counting objects: 100% (73/73), done.
remote: Total 126 (delta 73), reused 73 (delta 73), pack-reused 53
Receiving objects: 100% (126/126), 36.53 KiB | 667.00 KiB/s, done.
Resolving deltas: 100% (83/83), completed with 41 local objects.
From https://github.com/NixOS/nixpkgs
   9fbb82f46ef..dbdc5af9e81  master     -> refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-a267b8379116b24eca5d064cffc96b6ca6cfcd64/nixpkgs dbdc5af9e8145dbc7ffe71cf1c7287d7497f1c16
Preparing worktree (detached HEAD dbdc5af9e81)
Updating files: 100% (21848/21848), done.
HEAD is now at dbdc5af9e81 discord-canary: 0.0.103 -> 0.0.104
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-a267b8379116b24eca5d064cffc96b6ca6cfcd64/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit a267b8379116b24eca5d064cffc96b6ca6cfcd64
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-a267b8379116b24eca5d064cffc96b6ca6cfcd64/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages updated:
python37Packages.bravia-tv (1.0.1 → 1.0.5) python38Packages.bravia-tv (1.0.1 → 1.0.5)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-a267b8379116b24eca5d064cffc96b6ca6cfcd64/build.nix
[3 built, 36 copied (79.2 MiB), 14.2 MiB DL]
2 packages built:
python37Packages.bravia-tv python38Packages.bravia-tv

[0.0 MiB DL]
$ nix-shell /home/cole/.cache/nixpkgs-review/rev-a267b8379116b24eca5d064cffc96b6ca6cfcd64/shell.nix
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/72ib72q10yzlgx2jdw2d2zq93l9dc4sg-bash-interactive-4.4-p23-dev
copying path '/nix/store/72ib72q10yzlgx2jdw2d2zq93l9dc4sg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/rev-a267b8379116b24eca5d064cffc96b6ca6cfcd64]$
```
