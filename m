From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Tue, 29 Sep 2020 13:06:58 +0000
Message-ID: <98406.c700689710@nixpkgs.nixlore.dev>
In-Reply-To: <98406@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#issuecomment-700689710
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try to run `nixpkgs-review`. I just didn't mark in the template because I got this:

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (0.04 MiB download, 0.14 MiB unpacked):
  /nix/store/1f7ckaqwr5pgjc0rcvcylwjzv4i8pvkn-nixpkgs-review-2.4.0
copying path '/nix/store/1f7ckaqwr5pgjc0rcvcylwjzv4i8pvkn-nixpkgs-review-2.4.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 2665, done.
remote: Counting objects: 100% (2665/2665), done.
remote: Compressing objects: 100% (168/168), done.
remote: Total 5889 (delta 2618), reused 2506 (delta 2496), pack-reused 3224
Receiving objects: 100% (5889/5889), 4.06 MiB | 8.83 MiB/s, done.
Resolving deltas: 100% (4299/4299), completed with 1062 local objects.
From https://github.com/NixOS/nixpkgs
   366a677dbba..f89469957dc  master     -> refs/nixpkgs-review/0
$ git worktree add /home/thiagoko/.cache/nixpkgs-review/rev-db05be008b877bb75dc0fe45906452cb79d7702a-dirty/nixpkgs f89469957dcd2ca1c897325228ff9023f99a5725
Preparing worktree (detached HEAD f89469957dc)
Updating files: 100% (22804/22804), done.
HEAD is now at f89469957dc azure-cli: 2.11.1 -> 2.12.1
$ nix-env -f /home/thiagoko/.cache/nixpkgs-review/rev-db05be008b877bb75dc0fe45906452cb79d7702a-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```

Maybe I am running it wrong, but I did exactly what the PR template is showing.
