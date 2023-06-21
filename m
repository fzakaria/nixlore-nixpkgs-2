From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyfuse3: 3.2.2 -> 3.2.3
Date: Wed, 21 Jun 2023 20:55:14 +0000
Message-ID: <232218.c1601662766@nixpkgs.nixlore.dev>
In-Reply-To: <232218@nixpkgs.nixlore.dev>
References: <232218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232218#issuecomment-1601662766
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am getting:
```
nixpkgs-review pr 232218
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/232218/head:refs/nixpkgs-review/1
$ git worktree add /home/felix/.cache/nixpkgs-review/pr-232218-1/nixpkgs 07e2abd7e5faddde32860b7f7c0ce69f57dda81c
Preparing worktree (detached HEAD 07e2abd7e5f)
Updating files: 100% (35672/35672), done.
HEAD is now at 07e2abd7e5f Merge pull request #238988 from fpletz/pkgs/scrot-1.10
$ git merge --no-commit --no-ff f90b0d491664fe9881aae6cafec44b29fc37ed97
Auto-merging pkgs/development/python-modules/pyfuse3/default.nix
Automatic merge went well; stopped before committing as requested
error: attribute 'changelog' already defined at /home/felix/.cache/nixpkgs-review/pr-232218-1/nixpkgs/pkgs/development/python-modules/pyfuse3/default.nix:66:5

       at /home/felix/.cache/nixpkgs-review/pr-232218-1/nixpkgs/pkgs/development/python-modules/pyfuse3/default.nix:71:5:

           70|     maintainers = with maintainers; [ nyanloutre dotlambda ];
           71|     changelog = "https://github.com/libfuse/pyfuse3/blob/${version}/Changes.rst";
             |     ^
           72|   };
```
