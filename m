From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: fix install phase with Rust with custom target
Date: Sat, 06 Mar 2021 21:01:23 +0000
Message-ID: <115267.c792053850@nixpkgs.nixlore.dev>
In-Reply-To: <115267@nixpkgs.nixlore.dev>
References: <115267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115267#issuecomment-792053850
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git worktree add /home/teto/.cache/nixpkgs-review/pr-115267/nixpkgs 7d15e227cf3b30cddd083370814b8d1a2f05ed49
Preparing worktree (detached HEAD 7d15e227cf3)
Updating files: 100% (24774/24774), done.
HEAD is now at 7d15e227cf3 Merge pull request #115232 from xantoz/nyxt-more-platforms
$ git merge --no-commit ec5fb3cce8c8827575a1f2315e3a43b5be55d23c
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-115267/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/115267

2 packages built:
gnvim gnvim-unwrapped
```
it took a while but build passes locally. Binary works.
