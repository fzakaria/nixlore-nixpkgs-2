From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: add gnome-settings-daemon
Date: Thu, 16 Jul 2020 21:56:43 +0000
Message-ID: <93307.c659696619@nixpkgs.nixlore.dev>
In-Reply-To: <93307@nixpkgs.nixlore.dev>
References: <93307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93307#issuecomment-659696619
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nixpkgs-review rev a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 16, done.
remote: Counting objects: 100% (16/16), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 18 (delta 10), reused 15 (delta 10), pack-reused 2
Unpacking objects: 100% (18/18), 5.41 KiB | 616.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   b2bc0d33530..951e2175c30  master     -> refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc/nixpkgs 951e2175c3070e98b154b211de53ca4c570295b3
Preparing worktree (detached HEAD 951e2175c30)
Updating files: 100% (22137/22137), done.
HEAD is now at 951e2175c30 GZDoom 4.3.3 -> 4.4.2
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
xdg-desktop-portal-gtk

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc/build.nix
[1 built, 0.0 MiB DL]
1 package built:
xdg-desktop-portal-gtk

$ nix-shell /home/cole/.cache/nixpkgs-review/rev-a2260af5197288277e8a5ab2ac8e3f10a4d7bdcc/shell.nix
```
